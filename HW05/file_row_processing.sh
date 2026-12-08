#!/bin/bash
# 开启错误处理，遇到错误立即退出
set -e

# 定义变量
input_text="mobydick.txt"
rows_file="rows.txt"
output_file="post_processing_file.txt"

# 清空输出文件
> "$output_file"
count=0

# 逐行读取行号
while IFS= read -r line_num; do
    # 忽略空行
    if [ -n "$line_num" ]; then
        # 提取指定行内容
        line_content=$(sed -n "${line_num}p" "$input_text")
        # 打印到终端
        echo "$line_content"
        # 追加到输出文件
        echo "$line_content" >> "$output_file"
        # 统计行数
        count=$((count + 1))
    fi
done < "$rows_file"

echo "Processed $count lines."
