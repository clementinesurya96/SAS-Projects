/* Practice 5 - Task 1: Simulating data from distributions */

DATA random (drop = i);
	/* Set seed */
    call streaminit(1234);
    /* Simulate 50 values */
    do i=1 to 50;
	/* a. from a random variable which is uniformly distributed between 0 and 30 */
         a = rand('uniform', 0, 30);
    /* b. from a random variable which is exponentially distributed with a rate parameter of 5 */
         b = rand('exponential',5);
    /* c. from a binomial experiment where there are 8 trials and a 0.4 
    probability of success on each trial.*/
         c = rand('binomial',0.4,8);
    /* d. from a random variable which is Poisson distributed with a mean of 2.5 */
         d = rand('poisson',2.5);
         output;
    end;
run;

PROC print data=random (obs=10);
run;
