# Completions

GSCode supports two sources for completions:

1. "Code Completions" provided by Language Servers (LSPs) automatically installed by GSCode or via [GSCode Language Extensions](languages.md).
2. "Edit Predictions" provided by GSCode's own Zeta model or by external providers like [GitHub Copilot](#github-copilot) or [Supermaven](#supermaven).

## Language Server Code Completions {#code-completions}

When there is an appropriate language server available, GSCode will provide completions of variable names, functions, and other symbols in the current file. You can disable these by adding the following to your GSCode `settings.json` file:

```json [settings]
"show_completions_on_input": false
```

You can manually trigger completions with `ctrl-space` or by triggering the `editor::ShowCompletions` action from the command palette.

For more information, see:

- [Configuring Supported Languages](./configuring-languages.md)
- [List of GSCode Supported Languages](./languages.md)

## Edit Predictions {#edit-predictions}

GSCode has built-in support for predicting multiple edits at a time [via Zeta](https://huggingface.co/zed-industries/zeta), GSCode's open-source and open-data model.
Edit predictions appear as you type, and most of the time, you can accept them by pressing `tab`.

See the [edit predictions documentation](./ai/edit-prediction.md) for more information on how to setup and configure GSCode's edit predictions.
