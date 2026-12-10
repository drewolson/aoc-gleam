import unitest

pub fn main() {
  unitest.defaults()
  |> unitest.auto_workers
  |> unitest.ignored_tags(["slow"])
  |> unitest.run
}
