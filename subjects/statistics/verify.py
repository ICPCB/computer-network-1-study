"""Check content structure and independently recalculate numerical quiz keys."""
import json
import math
from fractions import Fraction
from pathlib import Path
from statistics import mean, variance

data = json.loads(Path(__file__).with_name('study.json').read_text())
assert [c['chapter'] for c in data] == list(range(1, 13))
assert sum(len(c['cards']) for c in data) == 96
assert sum(len(c['quiz']) for c in data) == 120
assert sum(len(c['problems']) for c in data) == 24
assert len({q[0] for c in data for q in c['quiz']}) == 120
for c in data:
    assert len(c['cards']) == 8 and len(c['quiz']) == 10 and len(c['problems']) == 2
    assert len({card[0] for card in c['cards']}) == 8
    assert all(len(card) == 5 for card in c['cards'])
    assert sum(q[2] is None for q in c['quiz']) == 4
    for prompt, answers, correct, note, ref in c['quiz']:
        assert prompt and note and ref.startswith(f'Lecture {c["chapter"]} ')
        assert len(set(answers)) == len(answers)
        if correct is not None:
            assert len(answers) == 4 and correct in range(4)
    assert all(len(p['steps']) >= 4 and p['tip'] for p in c['problems'])

# All four fill-in keys per lecture, derived separately from the content builder.
fills = [
    ['statistic', 2**4, 'retrospective', 'census'],
    [mean([1,2]), 100*3/20, mean([3,5,7,9]), 6/math.sqrt(4*25)],
    [math.perm(5,2), .2*.3, 1-.35, .8*.9],
    [12*.25, .5**3, 4, 3/.5],
    [.5, (2+8)/2, 3/2, 2/(2+3)],
    [.3/.5, 6/math.sqrt(9), 3/(2*5), 2*4-7],
    [round((2+6)/(2+2+10),4), mean([1,2,3,6]), 5+(-1)**2, 8**2/16],
    [1.96, 21-1, 1.96*6/math.sqrt(36), 40/100],
    [1-.2, 6-1-2, (52-50)/(4/math.sqrt(16)), .5],
    [15-1, 3/(6/math.sqrt(16)), 4/16+9/36, (20+30)/(100+100)],
    [10-2*3, 40/(12-2), math.sqrt(9/36), 1-25/100],
    [5-1, 90-50, 60/15, (4-1)*(3-1)],
]
checks = 0
for c, expected in zip(data, fills):
    questions = [q for q in c['quiz'] if q[2] is None]
    for q, value in zip(questions, expected):
        actual = q[1][0]
        if isinstance(value, str):
            assert actual == value, (c['chapter'], q[0], actual, value)
        else:
            assert math.isclose(float(actual), value, rel_tol=1e-10, abs_tol=1e-10), (c['chapter'], q[0], actual, value)
        checks += 1

# 1-based lecture and question indices for numerical multiple-choice keys.
mc = {
    (1,4): 2*3*4,
    (2,1): variance([2,4,6,8]), (2,3):18+1.5*(18-10), (2,4):(3*5+15)/4,
    (3,1):.4+.5-.2, (3,3):.12/.3, (3,4):math.comb(8,3), (3,5):1-(1-.9)**2,
    (4,2):10*.2*.8, (4,3):3*20/60, (4,4):1/.25, (4,5):round(math.exp(-2),4),
    (5,1):(14-10)/math.sqrt(4), (5,2):0, (5,3):1/5, (5,4):(8-2)**2/12, (5,5):10+.5,
    (6,1):4+9, (6,2):8-2*3, (6,5):2**2*1+3**2*4,
    (7,1):12/math.sqrt(36), (7,2):4+2**2, (7,3):2**2, (7,4):1/5,
    (8,6):math.ceil((1.96*10/2)**2),
    (9,3):round(math.erfc(2/math.sqrt(2)),4), (9,4):math.sqrt(.2*.8/100), (9,5):(3-1)*(4-1),
    (10,3):8+12-2,
    (11,1):24/12, (11,2):20-2, (11,4):(-.8)**2, (11,6):(-3)**2,
    (12,2):20-4, (12,3):(30/(3-1))/(40/(15-3)),
}
for (lecture, question), expected in mc.items():
    q = data[lecture-1]['quiz'][question-1]
    actual = float(Fraction(q[1][q[2]]))
    assert math.isclose(actual, expected, rel_tol=1e-10, abs_tol=1e-10), (lecture, question, actual, expected)
    checks += 1

print(f'PASS: 12 lectures, 96 cards, 72 MC + 48 fill-in, 24 written problems; {checks} recalculated quiz keys.')
