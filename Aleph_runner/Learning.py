from PyILP import *

def split_examples(po, ne, prefix, literal_id=2, output_dir="."):

    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    def get_constant(example):
        arguments = example.split("(", 1)[1].rsplit(")", 1)[0]
        return arguments.split(",")[literal_id].strip()

    # Collect unique constants from both lists
    constants = sorted({
        get_constant(example)
        for example in po
    })

    files = {}

    for idx, constant in enumerate(constants, start=1):

        # Collect corresponding examples
        pos_examples = [
            example for example in po
            if get_constant(example) == constant
        ]

        neg_examples = [
            example for example in ne
            if get_constant(example) == constant
        ]

        # Define file paths
        pos_file = output_dir / f"{prefix}_{constant}_pos.pl"
        neg_file = output_dir / f"{prefix}_{constant}_neg.pl"

        # Write examples
        pos_file.write_text(
            "\n".join(pos_examples) + ("\n" if pos_examples else ""),
            encoding="utf-8"
        )

        neg_file.write_text(
            "\n".join(neg_examples) + ("\n" if neg_examples else ""),
            encoding="utf-8"
        )

        # Store corresponding file paths
        files[idx] = [str(pos_file), str(neg_file)]

        print(
            f"{idx}. {constant}: "
            f"Positive = {len(pos_examples)}, "
            f"Negative = {len(neg_examples)}"
        )

    return files


def prepare_examples(positive_path, negative_path):
    pos_all = read_example(positive_path)
    neg_all = read_example(negative_path)
    pos_examples = sorted(set(pos_all))
    neg_examples = sorted(set(neg_all) - set(pos_all))
    return pos_examples, neg_examples


from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
PYGOL_DIR = BASE_DIR.parent / "PyGol-runner"
ALEPH_DIR = BASE_DIR.parent / "Aleph_runner"

# model_1 = aleph_learn(
#     file=str(PYGOL_DIR / "bk_files" / "combined_BK.pl"),
#     positive_example=str(PYGOL_DIR / "positive_examples" / "take_action.pl"),
#     negative_example=str(PYGOL_DIR / "negative_examples" / "take_action.pl"),
#     test_size=0.25,
#     settings=str(BASE_DIR / "aleph_modes_take_action.pl")
# )

# print(model_1.hypothesis)



# Avoid

instance_learning = 2
pos_example = str(PYGOL_DIR / "positive_examples" / "avoid.pl")
neg_example = str(PYGOL_DIR / "negative_examples" / "avoid.pl")



read_examples_pos, read_examples_neg = prepare_examples(
    pos_example, neg_example
)










files = split_examples(
    read_examples_pos,
    read_examples_neg,
    prefix="avoid",
    literal_id=2,
    output_dir="examples"
)
hypo = []
# for idx, (pos_file, neg_file) in files.items():

#     print(f"{idx}. Positive: {pos_file}, Negative: {neg_file}")

#     model_1 = aleph_learn(
#         file=str(PYGOL_DIR / "bk_files" / "combined_BK.pl"),
#         positive_example=str(ALEPH_DIR / pos_file),
#         negative_example=str(ALEPH_DIR / neg_file),
#         test_size=0.25,
#         settings=str(ALEPH_DIR / "aleph_modes_avoid.pl")
#     )
#     hypo.append(model_1.hypothesis)

model_1 = aleph_learn(
        file=str(PYGOL_DIR / "bk_files" / "combined_BK.pl"),
        positive_example=str(ALEPH_DIR / "examples" / "avoid_imminent_veryclose_pos.pl"),
        negative_example=str(ALEPH_DIR / "examples" / "avoid_imminent_veryclose_neg.pl"),
        test_size=0.25,
        settings=str(ALEPH_DIR / "aleph_modes_avoid.pl")
    )

print(model_1.hypothesis)



# model_1 = aleph_learn(
#     file=str(PYGOL_DIR / "bk_files" / "combined_BK.pl"),
#     positive_example=str(PYGOL_DIR / "positive_examples" / "avoid.pl"),
#     negative_example=str(PYGOL_DIR / "negative_examples" / "avoid.pl"),
#     test_size=0.25,
#     settings=str(BASE_DIR / "aleph_modes_avoid.pl")
# )

# print(model_1.hypothesis)