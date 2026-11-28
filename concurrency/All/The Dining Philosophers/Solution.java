class DiningPhilosophers {
    private final ReentrantLock[] forks = new ReentrantLock[5]; 

    public DiningPhilosophers() {
        for (int i = 0; i < 5; i++) forks[i] = new ReentrantLock();
    }

    // call the run() method of any runnable to execute its code
    public void wantsToEat(int philosopher,
                           Runnable pickLeftFork,
                           Runnable pickRightFork,
                           Runnable eat,
                           Runnable putLeftFork,
                           Runnable putRightFork) throws InterruptedException {
        
        int left = philosopher;
        int right = (philosopher + 1) % 5;

        int first = Math.min(left, right);
        int second = Math.max(right, left);

        forks[first].lock();
        forks[second].lock();

        try {
            pickLeftFork.run();
            pickRightFork.run();
            eat.run();
            putLeftFork.run();
            putRightFork.run();
        } finally {
            forks[first].unlock();
            forks[second].unlock();
        }
    }
}

// This is only breaking the circular wait (1 of 4 condition to get no deadlocks)