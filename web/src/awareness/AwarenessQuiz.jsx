import { useState } from 'react';
import { Badge, Button, Card } from '../design-system';

const questions = [
  {
    q: 'What is the safest immediate action during an earthquake if you are indoors?',
    options: [
      'Run outside immediately using the elevator',
      'Drop, Cover, and Hold On under sturdy furniture',
      'Stand next to a large glass window',
    ],
    answer: 1,
  },
  {
    q: 'How much drinking water should you store per person per day in a 72-hour kit?',
    options: ['1 cup', '1 gallon', '5 gallons'],
    answer: 1,
  },
  {
    q: 'What should you do if you smell a gas leak inside your home?',
    options: [
      'Turn on a light to inspect the stove',
      'Evacuate immediately without flipping switches and call from outside',
      'Close all windows and wait',
    ],
    answer: 1,
  },
  {
    q: 'During a flash flood, what should you do if you encounter a flooded road?',
    options: [
      'Drive through slowly',
      'Turn around and move to higher ground',
      'Walk across to test the depth',
    ],
    answer: 1,
  },
];

export function AwarenessQuiz() {
  const [index, setIndex] = useState(0);
  const [selected, setSelected] = useState(null);
  const [score, setScore] = useState(0);
  const [finished, setFinished] = useState(false);

  const current = questions[index];

  const handleNext = () => {
    if (selected === current.answer) {
      setScore((prev) => prev + 1);
    }
    if (index + 1 < questions.length) {
      setIndex((prev) => prev + 1);
      setSelected(null);
    } else {
      setFinished(true);
    }
  };

  const handleRestart = () => {
    setIndex(0);
    setSelected(null);
    setScore(0);
    setFinished(false);
  };

  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Disaster &amp; Safety Quiz</h2>
        <span className="text-xs text-slate-400">
          {finished ? 'Completed' : `Question ${index + 1} of ${questions.length}`}
        </span>
      </div>

      <Card>
        {finished ? (
          <div className="space-y-4 text-center py-4">
            <Badge>Quiz Complete</Badge>
            <h3 className="text-xl font-bold text-white">
              You scored {score} out of {questions.length}
            </h3>
            <p className="text-xs text-slate-400">
              Review the preparedness and response guides anytime to stay ready.
            </p>
            <Button size="sm" onClick={handleRestart}>
              Retake Quiz
            </Button>
          </div>
        ) : (
          <div className="space-y-4">
            <Badge>Multiple Choice</Badge>
            <h3 className="text-base font-semibold text-white">{current.q}</h3>
            <div className="space-y-2">
              {current.options.map((opt, optIdx) => (
                <button
                  key={opt}
                  type="button"
                  onClick={() => setSelected(optIdx)}
                  className={`w-full rounded-xl border px-4 py-3 text-left text-xs transition-colors cursor-pointer ${
                    selected === optIdx
                      ? 'border-indigo-500 bg-indigo-500/15 text-white'
                      : 'border-slate-800 bg-slate-950 text-slate-300 hover:border-slate-700'
                  }`}
                >
                  {opt}
                </button>
              ))}
            </div>
            <div className="flex justify-end">
              <Button size="sm" onClick={handleNext} disabled={selected === null}>
                {index + 1 === questions.length ? 'Finish Quiz' : 'Next Question'}
              </Button>
            </div>
          </div>
        )}
      </Card>
    </section>
  );
}
