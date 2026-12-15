use std::process::Command;

#[test]
fn reports_the_package_version_on_startup() {
    let output = Command::new(env!("CARGO_BIN_EXE_helmr"))
        .output()
        .expect("Helmr should start");

    assert!(output.status.success());
    assert!(output.stderr.is_empty());

    let expected = format!("helmr {}\n", env!("CARGO_PKG_VERSION"));
    assert_eq!(output.stdout, expected.as_bytes());
}
