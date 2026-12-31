#include <fmt/chrono.h>
#include <fmt/core.h>
#include <fmt/format.h>

int main() {
    // Use the 1 Jan 1970 epoch
    auto now = std::chrono::system_clock::from_time_t(0);

    // Leave out seconds, because precision is different on mac and linux
    std::string s = fmt::format("{:%Y-%m-%d %H:%M} is the time to test this package", now);
    fmt::print("{}\n", s);
}
