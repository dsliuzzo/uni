"""Genera e verifica l'eserciziario OFA.

Uso:  python gen.py            -> verifica tutte le domande e scrive ofa_esercizi.tex
La verifica controlla, per ogni domanda, che esattamente una opzione tra A-D sia
giusta (o nessuna, se la risposta è E) campionando i punti di frontiera di tutte
le opzioni in aritmetica esatta.
"""
import random
import re
import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).parent))
from domande import ESEMPIO, SEZIONI, SIMULAZIONI  # noqa: E402

x, y, k, m = sp.symbols('x y k m')
a, b = sp.symbols('a b', positive=True)
NS = dict(x=x, y=y, k=k, m=m, a=a, b=b,
          Iv=sp.Interval, Lo=sp.Interval.Lopen, Ro=sp.Interval.Ropen, Op=sp.Interval.open,
          U=sp.Union, F=sp.FiniteSet, R=sp.S.Reals, Reals=sp.S.Reals, Emp=sp.S.EmptySet,
          C=sp.Complement, oo=sp.oo, E=sp.E)
WORDS = {'pari', 'dispari', 'né', 'entrambe'}


def P(s):
    if isinstance(s, str) and s in WORDS:
        return s
    return sp.sympify(s, locals=NS)


# ------------------------------------------------------------------ valutazione esatta
def sgn(v):
    v = sp.sympify(v)
    if v.has(sp.zoo, sp.nan, sp.oo, -sp.oo):
        return None
    n = sp.N(v, 60)
    re, im = n.as_real_imag()
    if not re.is_number or abs(im) > 1e-35:
        return None
    if abs(re) < 1e-40:
        return 0
    return 1 if re > 0 else -1


def dom_ok(expr, v):
    for node in sp.preorder_traversal(expr):
        if isinstance(node, sp.log):
            if sgn(node.args[0].subs(x, v)) != 1:
                return False
        elif isinstance(node, sp.Pow):
            base, ex = node.args
            if not base.has(x):
                continue
            s = sgn(base.subs(x, v))
            if s is None:
                return False
            if ex.is_Rational and not ex.is_Integer and ex.q % 2 == 0 and s < 0:
                return False
            if ex.is_number and ex.is_negative and s == 0:
                return False
        elif isinstance(node, sp.tan):
            if sgn(sp.cos(node.args[0]).subs(x, v)) == 0:
                return False
    return True


def holds(pred, v):
    if pred is sp.true:
        return True
    if pred is sp.false:
        return False
    if isinstance(pred, sp.And):
        return all(holds(p, v) for p in pred.args)
    if isinstance(pred, sp.Or):
        return any(holds(p, v) for p in pred.args)
    if isinstance(pred, sp.Not):
        return not holds(pred.args[0], v)
    lhs, rhs = pred.lhs, pred.rhs
    if not (dom_ok(lhs, v) and dom_ok(rhs, v)):
        return False
    s = sgn((lhs - rhs).subs(x, v))
    if s is None:
        return False
    return {'==': s == 0, '<': s < 0, '<=': s <= 0, '>': s > 0, '>=': s >= 0, '!=': s != 0}[pred.rel_op]


def mem(S, v):
    r = S.contains(v)
    if r in (sp.true, sp.false):
        return bool(r)
    raise ValueError(f"appartenenza indecidibile: {v} in {S}")


def boundary_pts(S):
    if S is sp.S.EmptySet or S is sp.S.Reals:
        return []
    bd = S if isinstance(S, sp.FiniteSet) else S.boundary
    return [p for p in bd if p.is_finite and p.is_real]


def sample_points(sets, univ, extra):
    bds = []
    for S in sets:
        bds += boundary_pts(S)
    bds = sorted(set(bds), key=lambda p: float(p))
    eps = sp.Rational(1, 1000)
    pts = set()
    for p in bds:
        pts |= {p, p + eps, p - eps}
    for p, q in zip(bds, bds[1:]):
        pts.add((p + q) / 2)
    if bds:
        pts |= {bds[0] - 1, bds[-1] + 1}
    if univ is sp.S.Reals:
        pts |= {sp.Rational(i, 8) for i in range(-120, 121)}
        pts |= {sp.Integer(s) * sp.Rational(1, 10**j) for s in (1, -1) for j in range(1, 5)}
        pts |= {sp.Integer(v) for v in (-1000, -50, 50, 1000)}
    else:
        pts |= {i * sp.pi / 24 for i in range(48)}
        pts |= {sp.Rational(i, 16) for i in range(0, 101)}
    pts |= set(extra)
    return sorted([p for p in pts if mem(univ, p)], key=lambda p: float(p))


def eq_val(u, v):
    if isinstance(u, str) or isinstance(v, str):
        return u == v
    if isinstance(u, (tuple, sp.Tuple)):
        return isinstance(v, (tuple, sp.Tuple)) and len(u) == len(v) and all(eq_val(p, q) for p, q in zip(u, v))
    if isinstance(u, sp.Set) or isinstance(v, sp.Set):
        return u == v
    d = sp.simplify(sp.expand(u - v))
    if d == 0:
        return True
    if not d.free_symbols:
        return abs(sp.N(d, 50)) < 1e-35
    return False


# ------------------------------------------------------------------ verifica
def verify(q, tag):
    exp = [q['ans']] if q['ans'] < 4 else []
    kind = q['kind']
    warn = []
    if kind is None:
        return ["verifica manuale"]
    data = [P(d) for _, d in q['opts']]
    if kind == 'set':
        pred = P(q['pred'])
        truth = P(q['truth'])
        univ = P(q.get('univ', 'R'))
        pts = sample_points(data + [truth], univ, [])
        for v in pts:
            if holds(pred, v) != mem(truth, v):
                raise AssertionError(f"{tag}: la soluzione dichiarata è sbagliata in x={v}")
        match = [i for i, S in enumerate(data) if all(mem(S, v) == mem(truth, v) for v in pts)]
        for i in range(4):
            for j in range(i + 1, 4):
                if all(mem(data[i], v) == mem(data[j], v) for v in pts):
                    raise AssertionError(f"{tag}: opzioni {i} e {j} equivalenti")
        if isinstance(pred, sp.Equality):
            try:
                ss = sp.solveset(pred.lhs - pred.rhs, x, domain=univ)
                if isinstance(ss, sp.FiniteSet):
                    ss = sp.FiniteSet(*[s for s in ss if dom_ok(pred.lhs, s) and dom_ok(pred.rhs, s)])
                    if not eq_val(ss, truth):
                        if all(mem(truth, s) for s in ss):  # truth già verificata punto per punto
                            warn.append(f"solveset trova solo {ss} (dichiarato {truth})")
                        else:
                            raise AssertionError(f"{tag}: solveset dà {ss}, dichiarato {truth}")
                else:
                    warn.append(f"solveset non conclusivo: {ss}")
            except NotImplementedError:
                warn.append("solveset non implementato")
            # cambi di segno non spiegati dalla soluzione
            grid = [p for p in pts if dom_ok(pred.lhs, p) and dom_ok(pred.rhs, p)]
            vals = [(p, sgn((pred.lhs - pred.rhs).subs(x, p))) for p in grid]
            for (p, s1), (q2, s2) in zip(vals, vals[1:]):
                if s1 and s2 and s1 != s2 and not any(mem(sp.Interval(p, q2), t) for t in truth):
                    warn.append(f"cambio di segno tra {p} e {q2} senza radice dichiarata")
    elif kind == 'val':
        t = q['truth']
        truth = t(sp, x) if callable(t) else P(t)
        match = [i for i, d in enumerate(data) if eq_val(d, truth)]
    elif kind == 'fn':
        match = q['fn'](data, sp, x, y)
    else:
        raise ValueError(kind)
    if match != exp:
        raise AssertionError(f"{tag}: opzioni giuste {match}, attese {exp}")
    return warn


# ------------------------------------------------------------------ LaTeX
LET = "ABCDE"


def shuffle(q, seed):
    q = dict(q)
    if seed is None:
        return q
    perm = random.Random(seed).sample(range(4), 4)
    q['opts'] = [q['opts'][i] for i in perm]
    q['ans'] = perm.index(q['ans']) if q['ans'] < 4 else 4
    # le lettere citate nella soluzione si riferiscono all'ordine scritto: rimappale
    # (non tocca l'intervallo "(A)--(D)")
    q['sol'] = re.sub(r"(?<!--)\(([A-D])\)(?!--)",
                      lambda mt: "(" + LET[perm.index(LET.index(mt.group(1)))] + ")", q['sol'])
    return q


def item(q):
    o = [t for t, _ in q['opts']]
    return (r"\item \begin{minipage}[t]{\linewidth}" + q['text'] +
            r"\opts{" + "}{".join(o) + "}\\end{minipage}\n")


PREAMBLE = r"""\documentclass[11pt,a4paper]{article}
\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[italian]{babel}
\usepackage{lmodern}
\usepackage{amsmath,amssymb}
\usepackage[a4paper,margin=1.9cm,top=1.7cm,bottom=1.9cm]{geometry}
\usepackage{enumitem,multicol,array,fancyhdr,xcolor,titlesec,booktabs}
\usepackage[hidelinks]{hyperref}
\renewcommand{\le}{\leqslant}
\renewcommand{\ge}{\geqslant}
\setlength{\parindent}{0pt}
\definecolor{acc}{RGB}{30,70,140}
\titleformat{\section}{\Large\bfseries\color{acc}}{\thesection}{0.6em}{}
\titleformat{\subsection}{\large\bfseries\color{acc}}{}{0em}{}
\titlespacing*{\subsection}{0pt}{10pt}{4pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small OFA di Matematica --- Eserciziario}
\fancyhead[R]{\small\leftmark}
\fancyfoot[C]{\small\thepage}
\renewcommand{\headrulewidth}{0.4pt}
\newcommand{\opts}[4]{\par\vspace{3pt}%
  \setlength{\tabcolsep}{4pt}\begin{tabular}{@{}>{\raggedright}p{0.32\linewidth}>{\raggedright}p{0.32\linewidth}>{\raggedright\arraybackslash}p{0.30\linewidth}@{}}
  (A)~#1 & (B)~#2 & (E)~nessuna delle precedenti\tabularnewline[3pt]
  (C)~#3 & (D)~#4 & \end{tabular}}
\newcommand{\soluz}[2]{\par\vspace{2pt}{\small\colorbox{acc!8}{\parbox{\dimexpr\linewidth-2\fboxsep}{\textbf{Risposta (#1).} #2}}}}
\setlist[enumerate]{label=\textbf{\arabic*.},itemsep=9pt,leftmargin=2.1em}
"""

COVER = r"""
\thispagestyle{empty}
\begin{center}
{\small Università della Calabria --- Corsi di laurea in Ingegneria (DIMES)}\\[1.2cm]
{\Huge\bfseries\color{acc} OFA di Matematica}\\[0.3cm]
{\LARGE Eserciziario con simulazioni d'esame}\\[0.25cm]
{\large %(n)d esercizi a risposta multipla con soluzioni commentate}
\end{center}
\vspace{0.8cm}

\section*{Com'è fatta la prova}
L'unico esempio fornito dal docente (\emph{OFA\_30-10-2026}) contiene \textbf{7 domande a risposta multipla}, ciascuna con cinque opzioni: (A), (B), (C), (D) e sempre \textbf{(E) nessuna delle precedenti}.
Le domande sono soprattutto equazioni e disequazioni (esponenziali, fratte, irrazionali, logaritmiche) più una di aritmetica (mcm).
Le risposte sbagliate proposte nascono quasi sempre da \textbf{errori tipici}: soluzioni fuori dal campo di esistenza, zeri del denominatore non esclusi, verso della disuguaglianza non invertito, condizioni sulle radici dimenticate.
L'opzione (E) è a volte quella giusta: nell'esempio lo è nella domanda 7.

\section*{Com'è organizzato il fascicolo}
\begin{enumerate}[label=\arabic*.,itemsep=2pt]
\item \textbf{La prova d'esempio risolta}, domanda per domanda.
\item \textbf{Esercizi per argomento}, nello stesso formato dell'esame e nell'ordine del programma del precorso (prof.ssa Carbone, A.A.~2026/27).
\item \textbf{%(nsim)d simulazioni complete} da 7 domande, costruite come la prova d'esempio.
\item \textbf{Griglia delle risposte} e \textbf{soluzioni commentate} di tutti gli esercizi, in fondo al fascicolo.
\end{enumerate}

\section*{Consigli (generali, non indicati dal docente)}
\begin{itemize}[itemsep=2pt]
\item Prima di risolvere scrivi sempre il \textbf{campo di esistenza} (denominatori $\ne0$, argomenti dei logaritmi $>0$, radicandi delle radici pari $\ge0$) e alla fine controlla le soluzioni.
\item Nelle disequazioni fratte \textbf{non moltiplicare} per il denominatore: porta tutto a primo membro e usa la tabella dei segni.
\item Con base $0<a<1$ (esponenziali e logaritmi) il verso della disuguaglianza \textbf{si inverte}.
\item Con una sostituzione ($t=e^x$, $t=\ln x$, \dots) ricordati di tornare alla $x$ e dei vincoli su $t$ (per esempio $e^x>0$).
\item Spesso conviene \textbf{verificare} le opzioni sostituendo un valore semplice di $x$: è un controllo veloce per scartare quelle sbagliate.
\item Fai le simulazioni a tempo e senza guardare le soluzioni; poi correggi con la griglia e rileggi le soluzioni degli errori.
\end{itemize}

\vfill
{\small Gli esercizi sono originali, scritti sul modello della prova d'esempio e del programma del precorso; i risultati sono stati controllati con un programma di calcolo simbolico (le poche domande di logica, a mano).}
\newpage
\tableofcontents
\newpage
"""


def build():
    allq = []
    for i, q in enumerate(ESEMPIO):
        allq.append((f"esempio {i+1}", q))
    for s, (title, qs) in enumerate(SEZIONI):
        for i, q in enumerate(qs):
            allq.append((f"{title} #{i+1}", q))
    for s, qs in enumerate(SIMULAZIONI):
        for i, q in enumerate(qs):
            allq.append((f"simulazione {s+1} #{i+1}", q))
    nerr = 0
    for tag, q in allq:
        try:
            w = verify(q, tag)
            for msg in w:
                print(f"  [avviso] {tag}: {msg}")
        except Exception as e:  # noqa: BLE001
            nerr += 1
            print(f"ERRORE {e!r}")
    print(f"{len(allq)} domande verificate, {nerr} errori")
    if nerr:
        sys.exit(1)

    out = [PREAMBLE, r"\begin{document}"]
    ntot = sum(len(qs) for _, qs in SEZIONI) + sum(len(qs) for qs in SIMULAZIONI)
    out.append(COVER % dict(n=ntot, nsim=len(SIMULAZIONI)))

    # prova d'esempio risolta
    out.append(r"\section{La prova d'esempio risolta}" "\n")
    out.append(r"\begin{enumerate}" "\n")
    for q in ESEMPIO:
        out.append(item(q).replace(r"\end{minipage}", r"\soluz{" + LET[q['ans']] + "}{" + q['sol'] + r"}\end{minipage}"))
    out.append(r"\end{enumerate}" "\n")

    # esercizi per argomento
    out.append(r"\newpage\section{Esercizi per argomento}" "\n")
    sol_sez = []
    n = 0
    seed = 1000
    for title, qs in SEZIONI:
        out.append(r"\subsection{" + title + "}\n" + rf"\begin{{enumerate}}[start={n+1}]" "\n")
        rows = []
        for q in qs:
            seed += 1
            q = shuffle(q, seed)
            n += 1
            out.append(item(q))
            rows.append((n, q))
        out.append(r"\end{enumerate}" "\n")
        sol_sez.append((title, rows))

    # simulazioni
    sol_sim = []
    for s, qs in enumerate(SIMULAZIONI):
        out.append(r"\newpage" + rf"\section{{Simulazione d'esame {s+1}}}" "\n")
        out.append(r"\begin{center}\textbf{\large Esame OFA di Matematica}\end{center}"
                   r"\vspace{4pt}\noindent Cognome \rule{4.2cm}{0.4pt}\quad Nome \rule{4.2cm}{0.4pt}\quad CdS \rule{2.6cm}{0.4pt}\vspace{10pt}" "\n")
        out.append(r"\begin{enumerate}[itemsep=16pt]" "\n")
        # seme scelto in modo che la chiave non abbia 3 lettere uguali di fila
        for t in range(1000):
            sh = [shuffle(q, 5000 + 1000 * s + 10 * i + t) for i, q in enumerate(qs)]
            key = "".join(LET[q['ans']] for q in sh)
            if not any(key[j] == key[j + 1] == key[j + 2] for j in range(len(key) - 2)):
                break
        rows = []
        for i, q in enumerate(sh):
            out.append(item(q))
            rows.append((i + 1, q))
        out.append(r"\end{enumerate}" "\n")
        sol_sim.append((f"Simulazione {s+1}", rows))

    # griglia
    out.append(r"\newpage\section{Griglia delle risposte}" "\n")
    out.append(r"\subsection{Esercizi per argomento}" "\n")
    flat = [(nn, LET[q['ans']]) for _, rows in sol_sez for nn, q in rows]
    per_row = 15
    out.append(r"{\small\begin{center}" "\n")
    for i in range(0, len(flat), per_row):
        chunk = flat[i:i + per_row]
        out.append(r"\begin{tabular}{|l|" + "c|" * len(chunk) + r"}\hline" "\n")
        out.append(r"\textbf{n.} & " + " & ".join(str(nn) for nn, _ in chunk) + r"\\\hline" "\n")
        out.append(r"\textbf{risp.} & " + " & ".join(rf"\textbf{{{l}}}" for _, l in chunk) + r"\\\hline\end{tabular}\\[6pt]" "\n")
    out.append(r"\end{center}}" "\n")
    out.append(r"\subsection{Simulazioni d'esame}" "\n" r"\begin{center}\begin{tabular}{|l|ccccccc|}\hline" "\n")
    out.append(r"& 1 & 2 & 3 & 4 & 5 & 6 & 7\\\hline" "\n")
    for title, rows in sol_sim:
        out.append(title + " & " + " & ".join(rf"\textbf{{{LET[q['ans']]}}}" for _, q in rows) + r"\\" "\n")
    out.append(r"\hline\end{tabular}\end{center}" "\n")

    # soluzioni
    out.append(r"\bigskip\section{Soluzioni commentate}" "\n" r"\small" "\n")
    out.append(r"\subsection*{Esercizi per argomento}" "\n")
    for title, rows in sol_sez:
        out.append(r"\subsection{" + title + "}\n")
        out.append(r"\begin{description}[itemsep=3pt,leftmargin=0pt]" "\n")
        for nn, q in rows:
            out.append(rf"\item[{nn}. ({LET[q['ans']]})] " + q['sol'] + "\n")
        out.append(r"\end{description}" "\n")
    for title, rows in sol_sim:
        out.append(r"\subsection{" + title + "}\n")
        out.append(r"\begin{description}[itemsep=3pt,leftmargin=0pt]" "\n")
        for nn, q in rows:
            out.append(rf"\item[{nn}. ({LET[q['ans']]})] " + q['sol'] + "\n")
        out.append(r"\end{description}" "\n")
    out.append(r"\end{document}" "\n")
    Path(__file__).with_name("ofa_esercizi.tex").write_text("".join(out), encoding="utf-8")
    print("scritto ofa_esercizi.tex")


if __name__ == "__main__":
    build()
