# How to Lie With Models

Using a linear model (maybe ordinary-least squares regression) outside of the
range of data points. Also, this assumes the trend will hold in the future
which may not be true.

Correlation vs causation. This also occurs with the covariance matrix.
Especially relevant for big data, using one thing to predict another without 
proving a causal relationship.
i.e. using the daily temperature to predict the number of shark attacks. The
model will have a large enough training and test set. It may perform very well
out of sample, but it still won't hold up during a heat-wave when people are
recommended to stay indoors.

overfitting a model

limited training dataset

predicting unrelated things

Regression models being used with unreasonable precision. Say you are
predicting the number of minutes some showers a week based on age, income, time
of year, and gender. The model may predict 49.735 minutes, but that is too
precise. You need to take into account the margin of error on the measurements.

Getting tricky with classifier models with a tricky definition of each class.
Say you want to classify students at three levels of risk for absenteeism: low,
moderate, and severe. You could define the groups as follows:
- low = no absences in a year
- moderate = one absence in a year
- severe = more than one absence in a year
obviously this is a bad definition, but would definitely scare the district
into thinking they have a absenteeism crisis.

Models used to prove causation. Consider the example above of absenteeism. Say
you used reasonable definitions of the three groups (low=<5, moderate=6-20,
severe=>20) and classified students using previous absences, adults in the
home, grade level, time spent at public parks, and household income.
Remember, severe absenteeism is rare in this situation based on our more
reasonable definition (this means our definition is working). If only 10 kids
in a school of 800 kids are severely truant and it's because they are in a gang
which hangs out in a nearby public park, then the model may see time in public
parks as the most predictive factor and weight it highly. A naive or mal-intent
researcher/PR spokesperson may then assume that parks are causing our students
to skip school and try to ban parks.


