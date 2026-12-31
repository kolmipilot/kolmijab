// Stops a release without the models.
//
// The models are not in the repository because of their size. HEMTT only warns about a missing model, and an empty
// placeholder in its place would go into the package unnoticed.

let models = [
    ["vehicle", "data", "kolmijab_jab.p3d"],
    ["bridge", "data", "kolmijab_bridge.p3d"]
];
let hint = "Put the real model there before a release. It is only kept locally and in the release packages.";

for parts in models {
    let model = HEMTT_RFS.join("addons");
    let name = "addons";
    for part in parts {
        model = model.join(part);
        name += "/" + part;
    }

    if !model.exists() {
        fatal("The model " + name + " is missing. " + hint);
    }

    // Placeholders are text. The real model is binary, so reading it as text fails
    let is_text = true;
    try {
        model.open_file().read();
    } catch {
        is_text = false;
    }
    if is_text {
        fatal(name + " is a placeholder and not the model. " + hint);
    }
}
