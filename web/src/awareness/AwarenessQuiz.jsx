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
    explanation: 'Dropping under sturdy furniture protects you from falling debris; elevators may fail.',
  },
  {
    q: 'How much drinking water should you store per person per day in a 72-hour kit?',
    options: ['1 cup', '1 gallon', '5 gallons'],
    answer: 1,
    explanation: '1 gallon per person per day covers drinking and basic sanitation needs.',
  },
  {
    q: 'What should you do if you smell a gas leak inside your home?',
    options: [
      'Turn on a light to inspect the stove',
      'Evacuate immediately without flipping switches and call from outside',
      'Close all windows and wait',
    ],
    answer: 1,
    explanation: 'Electrical switches can create sparks that ignite leaking gas.',
  },
  {
    q: 'During a flash flood, what should you do if you encounter a flooded road?',
    options: [
      'Drive through slowly',
      'Turn around and move to higher ground',
      'Walk across to test the depth',
    ],
    answer: 1,
    explanation: 'Just 6 inches of moving water can knock a person down, and 12 inches can carry away a vehicle.',
  },
];

export function AwarenessQuiz() {
  const [index, setIndex] = useState(0);
  const [selected, setSelected] = useState(null);
  const [answers, setAnswers] = useState([]);
  const [finished, setFinished] = useState(false);

  const current = questions[index];
  const progress = finished
    ? 100
    : Math.round(((index + (selected !== null ? 1 : 0)) / questions.length) * 100);
  const score = answers.filter((a, i) => a === questions[i].answer).length;

  const handleNext = () => {
    const nextAnswers = [...answers, selected];
    setAnswers(nextAnswers);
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
    setAnswers([]);
    setFinished(false);
  };

  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Disaster &amp; Safety Quiz</h2>
        <span className="text-xs text-slate-400">
          {finished ? `Score: ${score}/${questions.length}` : `Question ${index + 1} of ${questions.length}`}
        </span>
      </div>

      {/* Progress Bar */}
      <div className="h-2 w-full overflow-hidden rounded-full bg-slate-800">
        <div
          className="h-full bg-indigo-500 transition-all duration-300"
          style={{ width: `${progress}%` }}
        />
      </div>

      <Card>
        {finished ? (
          <div className="space-y-5 py-2">
            <div className="text-center space-y-2">
              <Badge>Quiz Results · {Math.round((score / questions.length) * 100)}%</Badge>
              <h3 className="text-xl font-bold text-white">
                You scored {score} out of {questions.length}
              </h3>
            </div>

            <div className="space-y-3">
              {questions.map((item, i) => {
                const isCorrect = answers[i] === item.answer;
                return (
                  <div
                    key={item.q}
                    className={`rounded-xl border p-3 text-xs ${
                      isCorrect
                        ? 'border-emerald-500/30 bg-emerald-500/10 text-emerald-200'
                        : 'border-red-500/30 bg-red-500/10 text-red-200'
                    }`}
                  >
                    <p className="font-semibold text-white">{i + 1}. {item.q}</p>
                    <p className="mt-1">
                      {isCorrect ? '✓ Correct' : `✗ Correct answer: ${item.options[item.answer]}`}
                    </p>
                    <p className="mt-1 text-slate-300">{item.explanation}</p>
                  </div>
                );
              })}
            </div>

            <div className="flex justify-center">
              <Button size="sm" onClick={handleRestart}>
                Retry Quiz
              </Button>
            </div>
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
                {index + 1 === questions.length ? 'View Results' : 'Next Question'}
              </Button>
            </div>
          </div>
        )}
      </Card>
    </section>
  );
}
