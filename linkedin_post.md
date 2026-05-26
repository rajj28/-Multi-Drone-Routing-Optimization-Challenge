# LinkedIn Post

🚁 **Tackling a Beast: Multi-Drone Routing Optimization Challenge**

Just spent an intense session on one of the most challenging optimization problems I've encountered - a drone routing contest from the **HackerRank × Goldman Sachs Hackathon**.

**The Problem:**
Route multiple drones to deliver packages across a city with:
- Dynamic no-fly zones (time-varying circles & rectangles)
- Battery constraints requiring strategic charging
- Payload limits and energy costs
- Tight delivery deadlines
- Complex scoring: deliveries × 100 - energy × 0.1 - makespan × 0.05

**The Challenge:**
This isn't your typical VRP (Vehicle Routing Problem). It's a hybrid of:
- Multi-agent path planning
- Time-dependent obstacle avoidance
- Energy-constrained routing
- Real-time scheduling optimization

**My Approach:**
Started with a greedy baseline (39.57 score) and systematically upgraded:

✅ Fixed critical bugs (dead drone removal, broken 2-opt)
✅ Implemented NFZ waypoint routing (detours vs waiting)
✅ Added regret-based insertion heuristics
✅ Built geographic clustering for delivery batching
✅ Integrated local search (2-opt, Or-opt)
✅ Added intelligent caching for performance

**Final Score: 42.02/100**

**The Reality Check:**
Despite hours of optimization and implementing competitive programming techniques, I plateaued around 42. The gap to 90-100 (leaderboard level) reveals how elite contestants think differently - they likely use:
- Large Neighborhood Search (LNS)
- Simulated Annealing / Tabu Search
- Parallel multi-start strategies
- Advanced metaheuristics

**Key Takeaways:**
1. **Local optimization ≠ Global optimum** - Greedy algorithms plateau fast
2. **Domain knowledge matters** - Understanding NFZ geometry saves massive time
3. **Bugs are expensive** - One "dead drone" bug cost 50+ deliveries
4. **Time complexity is real** - Had to balance search depth vs timeout constraints

This problem humbled me and showed there's always another level in competitive optimization. The journey from 39 → 42 taught me more than reaching 100 would have.

Full solution on GitHub (link in comments) 👇

#CompetitiveProgramming #Optimization #Algorithms #HackerRank #GoldmanSachs #DroneRouting #OperationsResearch #ProblemSolving

---

**What's the hardest optimization problem you've tackled? Drop your war stories below! 👇**
