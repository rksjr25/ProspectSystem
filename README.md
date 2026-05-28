# Prospect System

How To Run:

1. Assuming ruby, rails, and git are downloaded, clone the repository in a new project. I used RubyMine with Rails version 8.1.3 and Ruby version 4.0.5 for this project.
2. Run 'bundle install'. I didn't add any extra gems to the project, but this should hopefully cover any misaligned versions. (This hopefully won't be necessary. I include every piece of the ruby on rails project in the GitHub to be cloned, so you can try to skip this step if everything looks okay beforehand!)
3. Run 'ruby bin/rails server'.
4. Navigate in your browser to 'http://localhost:3000/'

Features I would have loved to include with more time:

1. Data entry for specific measurements. This could be handled in the description, but having form fields for Arm Length, Hand Size, Wingspan, along with athletic testing like 40-yard dash would be helpful.
2. For the Prospects view, an "Export to CSV" button would go a long way. This would allow scouts to have a copy of the prospects in a spreadsheet whenever they wanted. I didn't want to have to bring "CSV" into this project, so I decided against it.
3. A definitive school list. Currently, users have to manually type in school names. While this is fine, having a built-in list of every school would allow for search functionality on each school, provide a way to access pngs for the cards, would prevent typos (i.e. "Maryland" vs. "University of Maryland"), and could be used to sort schools for area scouts.
4. Flag indicators for prospects. I added one of these (the Red Star) to give an idea of how it could work, but adding more flags for important notes (Injury Concern, Character Concern, Missing Length Requirements, etc.) would give scouts tons of info at a glance.
5. On the technical side of the house - text box sanitation. I added tons of sanitation for grade values and spent a lot of time locking down the inputs to avoid string/int/floating point problems, but I didn't have time to sanitize text boxes. If this was hooked up to DB, this would be a priority.
6. Dark Mode. I'm personally a fan, even if I know not everyone is. Would have been great to have a Dark Mode toggle that flipped the application's color scheme.
7. Testing. Didn't have time to add testing for the mock system, but in a real application this would have also been a priority.

AI Tools:

I try to use AI Tools fairly minimally in my normal coding and mostly stuck to that during this process as well. For this project, as I was jumping into Ruby for the first time since college and Ruby on Rails for the first time ever,
I consulted the built-in AI Agent from RubyMine for initial setup purposes. I used it to help make sure I was installing the services and gems correctly and to get the initial structure for a page and routing up so that I
could build and iterate on top of it. This saved me a lot of time and helped push me in the correct direction for naming conventions and structure within Ruby on Rails. I, of course, paired this with Ruby and Rails documentation
to help figure out some of the nuances of the tech. Outside of this, I didn't end up using AI much on this project. Luckily, I've spent years looking at big boards and mock drafts from plenty of online sources (my favorites,
design wise, being The Ringer, PFF, PFN, and NFL Mock Draft Database), so I had plenty of ideas coming into this project, and the design came naturally. I had a ton of fun trying to place myself in the perspective of a scout
and trying to see what they would appreciate the most in the application!
