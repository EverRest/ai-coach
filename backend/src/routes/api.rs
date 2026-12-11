use laravel::http::middleware::LimitBody;
use laravel::prelude::*;

use crate::http::handlers::import;

pub fn routes(route: &mut Router) {
    // A 5 MB photo is about 7 MB in base64.
    route
        .post("/v1/import", import::store)
        .middleware(LimitBody::megabytes(8));
}
