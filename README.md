# Prospect System

How To Run:

1. Assuming ruby, rails, and git are downloaded, clone the repository in a new project. I used RubyMine with Rails version 8.1.3 and Ruby version 4.0.5 for this project.
2. Run 'bundle install'. I only added one extra gem to this project (csv), so this is mostly precautionary. (This hopefully won't be necessary. I include every piece of the ruby on rails project in the GitHub to be cloned, so you can try to skip this step if everything looks okay beforehand!)
3. Run 'ruby bin/rails server'.
4. Navigate in your browser to 'http://localhost:3000/'

Features I would have loved to include with more time/resources:

1. Data entry for specific measurements. This could be handled in the description, but having form fields for Arm Length, Hand Size, Wingspan, along with athletic testing like 40-yard dash would be helpful.
2. A definitive school list. Currently, users have to manually type in school names. While this is fine, having a built-in list of every school would allow for search functionality on each school, provide a way to access school logo pngs for the cards, would prevent typos (i.e. "Maryland" vs. "University of Maryland"), and could be used to sort schools for area scouts or sort schools by conference.
3. Player headshots for the Big Board. Prominent across the industry, but player headshots are incredibly helpful for scouts – especially when you run into years with similarly named prospects. (à la the 2023 draft where we had two Byron Youngs on the Defensive Line as prospects)
4. Flag indicators for prospects. I added one of these (the Red Star) to give an idea of how it could work, but adding more flags for important notes (Injury Concern, Character Concern, Missing Length Requirements, etc.) would give scouts tons of info at a glance.
5. Embedded links to internal film software. Would allow scouts to jump instantly from the player card on the Big Board to their film if they needed to show off the player or check their grade again.
6. On the technical side of the house - text box sanitation. I added tons of sanitation for grade values and spent a lot of time locking down the inputs to avoid string/int/floating point problems, but I didn't have time to sanitize text boxes. If this was hooked up to DB, this would be a priority.
7. Dark Mode. I'm personally a fan, even if I know not everyone is. Would have been great to have a Dark Mode toggle that flipped the application's color scheme.
8. Testing. Didn't have time to add testing for the mock system, but in a real application this would have also been a priority.
9. With a subscription to a data collection operation (i.e. PFF), the application could be hooked up to instantly scrape game data and statistics for the players on the board as the season progresses.
10. Updated CSV naming conventions/data style. The current CSV implementation could definitely be improved for readability's sake, but the current functionality with the ability to export filtered prospects felt like a good stopping point for the mock-up.

AI Tools:

I try to use AI Tools fairly minimally in my normal coding and mostly stuck to that during this process as well. For this project, as I was jumping into Ruby for the first time since college and Ruby on Rails for the first time ever,
I consulted the built-in AI Agent from RubyMine for initial setup purposes. I used it to help make sure I was installing the services and gems correctly and to get the initial structure for a page and routing up so that I
could build and iterate on top of it. This saved me a lot of time and helped push me in the correct direction for naming conventions and structure within Ruby on Rails. I, of course, paired this with Ruby and Rails documentation
to help figure out some of the nuances of the tech. Outside of this, I didn't end up using AI much on this project. Luckily, I've spent years looking at big boards and mock drafts from plenty of online sources (my favorites,
design wise, being The Ringer, PFF, PFN, and NFL Mock Draft Database), so I had plenty of ideas coming into this project, and the design came naturally. I had a ton of fun trying to place myself in the perspective of a scout
and trying to see what they would appreciate the most in the application!
