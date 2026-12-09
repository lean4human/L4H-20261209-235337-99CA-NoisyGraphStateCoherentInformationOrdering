# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Coherent information ordering by subsystem size in noisy graph states

## Original statement

    Under the assumptions below, define the two coherent informations by
    $$
    \mathcal I_A=H(\rho_A)-H(\rho_{AB}),\qquad
    \mathcal I_B=H(\rho_B)-H(\rho_{AB}).
    $$
    Sajjad, Kaur, Goodenough, Towsley and Guha conjecture in §5.4 that the subsystem with more qubits has the larger coherent information. Prove or disprove the non-strict form of this conjecture. For every such $G$, bipartition and common $P$, does $n_A>n_B$ imply $\mathcal I_B\le \mathcal I_A$?

## Source or original work

    Aqil Sajjad, Eneet Kaur, Kenneth Goodenough, Don Towsley and Saikat Guha. Lower bounds on bipartite entanglement in noisy graph states. Quantum 10, 2111 (2026), DOI 10.22331/q-2026-05-21-2111. The cited version is arXiv:2404.09014v2, 1 May 2026. §5.4, first paragraph, printed p. 19 (PDF p. 19). See also the Properties paragraph on p. 15 and the noise and entropy definitions in §§2.2–2.3 on p. 3, Eqs. (3)–(5).

## Definitions and assumptions

    Let $G$ be any finite simple graph on the disjoint union of two sets of qubits $A$ and $B$, with sizes $n_A=|A|$ and $n_B=|B|$. Edges may lie within either subsystem or join the two subsystems. Each qubit is independently prepared in the state
    $$
    \sigma_P=P\lvert +\rangle\!\langle +\rvert+(1-P)\lvert -\rangle\!\langle -\rvert,
    \qquad P\in[0,1],
    $$
    where $\lvert\pm\rangle=(\lvert0\rangle\pm\lvert1\rangle)/\sqrt{2}$ and $P$ is common to all qubits. Let $U_G$ be the product of the controlled-$Z$ gates over the edges of $G$. Define
    $$
    \rho_{AB}=U_G\,\sigma_P^{\otimes(n_A+n_B)}U_G^\dagger,\qquad
    \rho_A=\operatorname{Tr}_B\rho_{AB},\qquad
    \rho_B=\operatorname{Tr}_A\rho_{AB}.
    $$
    Write $H(\rho)=-\operatorname{Tr}(\rho\log_2\rho)$ for the von Neumann entropy in bits, with the convention $0\log_2 0=0$.
