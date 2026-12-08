# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alon–Grabarz–Grytczuk–Więcławska Conjecture 1.2 for one-colour necklaces with five or more thieves

## Original statement

    For every pair of integers $t\ge 5$ and $m\ge 1$, let an open necklace consist of $tm$ beads of one colour. Give each bead $x$ an arbitrary nonnegative real value $v(x)$, shared by all thieves. Show that at most $2(t-1)$ cuts between consecutive beads suffice to divide the necklace into pieces and assign the pieces to $t$ thieves so that each bundle $B_i$ contains exactly $m$ beads and the bundles are envy-free up to one bead (EF1).
    
    Write $v(B)=\sum_{x\in B}v(x)$ for the total value of a bundle and $M(B)$ for the value of its most valuable bead. The EF1 condition is the following inequality for every pair $i,j$.
    $$
    v(B_i)\ge v(B_j)-M(B_j).
    $$

## Source or original work

    Noga Alon, Zuzanna Grabarz, Jarosław Grytczuk and Marta Więcławska, Fair splitting of necklaces with valued beads, arXiv:2612.09956v1 (6 December 2026). Definition 1.1 and Conjecture 1.2, p. 2. The remaining one-colour range is the k = 1, t ≥ 5 entry of Table 1, p. 4, and §6.1, p. 23.

## Definitions and assumptions

    Beads are distinguished by their positions and each piece is assigned whole to one thief. Every bead is assigned exactly once. The cut count is the number of consecutive positions assigned to different thieves. The necklace is linearly ordered, so its two ends are separate. By convention, $M(\varnothing)=0$.
