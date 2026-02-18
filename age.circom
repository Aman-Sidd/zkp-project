pragma circom 2.0.0;

include "node_modules/circomlib/circuits/comparators.circom";

template AgeCheck() {
    signal input age;
    signal output isAdult;

    component gte = GreaterEqThan(8);

    gte.in[0] <== age;
    gte.in[1] <== 18;

    isAdult <== gte.out;
}

component main = AgeCheck();
