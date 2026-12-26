mod input;

pub(crate) mod chrome;
pub(crate) mod edge;
pub(crate) mod firefox;

const USER_AGENT: &str = concat!("wepub/", env!("CARGO_PKG_VERSION"));
