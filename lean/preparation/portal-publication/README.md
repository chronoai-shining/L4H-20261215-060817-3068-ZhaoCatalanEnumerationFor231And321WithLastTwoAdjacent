# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Catalan enumeration for the 2-31 and 3-21 avoiding stack

## Original statement

    Let $\mathrm{SC}_{2\underline{31},\,3\underline{21}}$ process an input permutation from left to right through a right-greedy stack that simultaneously avoids the vincular patterns $2\underline{31}$ and $3\underline{21}$, read from top to bottom. It pushes the next input entry whenever the resulting stack avoids both patterns. If the push would create either pattern, it pops the top entry to the output and tries the same input entry again. Once the input is exhausted, it pops the remaining stack to the output.
    
    Let $\operatorname{Sort}_n(\mathrm{SC}_{2\underline{31},\,3\underline{21}})$ be the set of permutations of $\{1,\ldots,n\}$ whose output under this map avoids the classical pattern $231$. Equivalently, West’s stack-sorting map $s$ sends this output to the identity permutation.
    
    Zhao conjectures that for every positive integer $n$,
    $$
    \left|\operatorname{Sort}_n(\mathrm{SC}_{2\underline{31},\,3\underline{21}})\right|=C_n,
    \qquad C_n=\frac{1}{n+1}\binom{2n}{n}.
    $$
    Here $C_n$ is the $n$th Catalan number (OEIS A000108).

## Source or original work

    William Zhao, Stack-sorting with stacks avoiding vincular patterns, arXiv:2410.17057v1 (2024), Section 5, page 21, Table 4 and the sentence immediately following it.

## Definitions and assumptions

    In a stack occurrence at positions $i<j<k$, both vincular patterns require $k=j+1$. An occurrence of $2\underline{31}$ has values $c<a<b$ and an occurrence of $3\underline{21}$ has values $c<b<a$, where $a,b,c$ are the entries in that top-to-bottom order. The classical output pattern $231$ requires $c<a<b$ at three increasing positions with no adjacency condition.

## Source attribution

Authors: William Zhao

Location: Section 5, printed and PDF page 21, Table 4, third pair in the first line of the Catalan row, and the conjecture sentence immediately after the table.

William Zhao posed the vincular pair in Table 4. Knuth supplies the classical 231 output test. Baril, Cerbai, Khalil and Vajnovszki, Theorem 2, and Berlow, Corollary 1.7, prove the classical Catalan enumeration. The source audit supplies the joint adjacent crossing implication, which identifies the two first stacks and transfers those proofs to every positive length in Zhao's question.

Previous manuscript commit: `060b36bb78d12b97c49892cbcb241c9612717573`

## 中文题名

同时规避 2-31 和 3-21 的栈排序的卡特兰计数

## 中文题面

令 $\mathrm{SC}_{2\underline{31},\,3\underline{21}}$ 从左到右读取输入排列，并通过一个按右贪心规则操作的栈处理。栈内元素从栈顶向栈底读取，必须同时规避相邻受限模式 $2\underline{31}$ 和 $3\underline{21}$。如果压入下一个输入元素后栈仍规避两种模式，就压入该元素。如果压入会形成任一种模式，就将栈顶弹出到输出，再尝试压入同一个输入元素。输入读完后，将栈内剩余元素依次弹出到输出。

令 $\operatorname{Sort}_n(\mathrm{SC}_{2\underline{31},\,3\underline{21}})$ 表示 $\{1,\ldots,n\}$ 的排列中，经此映射得到的输出规避经典模式 $231$ 的那些排列。等价地，再对该输出施加 West 的栈排序映射 $s$，会得到恒等排列。

Zhao 猜想，对每个正整数 $n$，都有
$$
\left|\operatorname{Sort}_n(\mathrm{SC}_{2\underline{31},\,3\underline{21}})\right|=C_n,
\qquad C_n=\frac{1}{n+1}\binom{2n}{n}.
$$
其中 $C_n$ 为第 $n$ 个卡特兰数（OEIS A000108）。

## 中文假设

若栈中三个位置 $i<j<k$ 构成模式的一个出现，两种相邻受限模式均要求 $k=j+1$。设这三个位置从栈顶向栈底的值依次为 $a,b,c$，则 $2\underline{31}$ 要求 $c<a<b$，而 $3\underline{21}$ 要求 $c<b<a$。输出中的经典模式 $231$ 要求三个递增位置上的值满足 $c<a<b$，对位置无相邻要求。

## 中文来源说明

William Zhao，《Stack-sorting with stacks avoiding vincular patterns》，arXiv:2410.17057v1（2024），印刷及 PDF 第 21 页第 5 节表 4 的卡特兰数行第一行第三组，以及表后紧接的猜想句。
