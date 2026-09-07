"""
Minimal Gene generation example.

This example intentionally contains no checkpoint or dataset.
Supply a compatible released checkpoint through your deployment
configuration.
"""

from gene.inference.engine import GeneInferenceEngine


def main():
    engine = GeneInferenceEngine()

    response = engine.generate_reply(
        [
            {
                "role": "user",
                "content": "Explain what Gene AI is in three sentences."
            }
        ],
        max_new_tokens=128,
    )

    print(response)


if __name__ == "__main__":
    main()
