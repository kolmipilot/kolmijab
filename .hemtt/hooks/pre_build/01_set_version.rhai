let modcpp = HEMTT_VFS.join("mod.cpp")
    .open_file()
    .read();
modcpp.replace("TMP_VERSION",
    HEMTT.project()
    .version()
    .to_string_short()
);
HEMTT_VFS.join("mod.cpp")
    .create_file()
    .write(modcpp);
print("mod.cpp version set to " + HEMTT.project().version());

// The build gets the maintained README from docs, with the version filled in.
// The one in the root is the copy of the last release and can be out of date
let readme = HEMTT_RFS.join("docs").join("README.md")
    .open_file()
    .read();
readme.replace("TMP_VERSION",
    HEMTT.project()
    .version()
    .to_string_short()
);
HEMTT_VFS.join("README.md")
    .create_file()
    .write(readme);
print("README.md version set to " + HEMTT.project().version());
