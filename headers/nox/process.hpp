#pragma once
#include <string>
#include <vector>

namespace nox::process{
    struct result{
        int         exit_code;
        std::string output_text;
    };

    result execute(const std::string& executable, const std::vector<std::string>& arguments);
}
