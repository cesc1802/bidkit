#!/bin/bash

# Export Proposal Script
# Converts markdown proposal to various formats

set -e

# Configuration
INPUT_DIR="./proposals"
OUTPUT_DIR="./output"
TEMPLATE_DIR="./templates"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Functions
print_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check dependencies
check_dependencies() {
    local missing=0
    
    if ! command -v pandoc &> /dev/null; then
        print_warn "pandoc not found. Install with: apt-get install pandoc"
        missing=1
    fi
    
    if ! command -v wkhtmltopdf &> /dev/null; then
        print_warn "wkhtmltopdf not found (for PDF). Install with: apt-get install wkhtmltopdf"
    fi
    
    return $missing
}

# Create output directory
setup_output() {
    mkdir -p "$OUTPUT_DIR"
    print_info "Output directory: $OUTPUT_DIR"
}

# Convert markdown to DOCX
to_docx() {
    local input=$1
    local output="${OUTPUT_DIR}/$(basename "${input%.md}").docx"
    
    print_info "Converting to DOCX: $output"
    
    pandoc "$input" \
        -f markdown \
        -t docx \
        --toc \
        --toc-depth=3 \
        -o "$output"
    
    print_info "Created: $output"
}

# Convert markdown to PDF
to_pdf() {
    local input=$1
    local output="${OUTPUT_DIR}/$(basename "${input%.md}").pdf"
    
    print_info "Converting to PDF: $output"
    
    pandoc "$input" \
        -f markdown \
        -t pdf \
        --toc \
        --toc-depth=3 \
        --pdf-engine=wkhtmltopdf \
        -o "$output"
    
    print_info "Created: $output"
}

# Convert markdown to HTML
to_html() {
    local input=$1
    local output="${OUTPUT_DIR}/$(basename "${input%.md}").html"
    
    print_info "Converting to HTML: $output"
    
    pandoc "$input" \
        -f markdown \
        -t html5 \
        --toc \
        --toc-depth=3 \
        --standalone \
        --self-contained \
        -o "$output"
    
    print_info "Created: $output"
}

# Process Mermaid diagrams (requires mermaid-cli)
process_mermaid() {
    local input=$1
    local temp_dir=$(mktemp -d)
    
    print_info "Processing Mermaid diagrams..."
    
    # Extract and convert mermaid blocks
    # This is a simplified version - full implementation would parse the markdown
    
    if command -v mmdc &> /dev/null; then
        print_info "Mermaid CLI found, processing diagrams"
        # mmdc would process diagrams here
    else
        print_warn "Mermaid CLI not found. Diagrams will remain as code blocks."
        print_warn "Install with: npm install -g @mermaid-js/mermaid-cli"
    fi
}

# Main export function
export_proposal() {
    local input=$1
    local format=${2:-all}
    
    if [ ! -f "$input" ]; then
        print_error "File not found: $input"
        exit 1
    fi
    
    setup_output
    
    case $format in
        docx)
            to_docx "$input"
            ;;
        pdf)
            to_pdf "$input"
            ;;
        html)
            to_html "$input"
            ;;
        all)
            to_docx "$input"
            to_html "$input"
            # PDF requires additional setup
            if command -v wkhtmltopdf &> /dev/null; then
                to_pdf "$input"
            fi
            ;;
        *)
            print_error "Unknown format: $format"
            print_info "Supported formats: docx, pdf, html, all"
            exit 1
            ;;
    esac
    
    print_info "Export complete!"
}

# Help message
show_help() {
    cat << EOF
Proposal Export Script

Usage:
    ./export-proposal.sh <input.md> [format]

Formats:
    docx    - Microsoft Word document
    pdf     - PDF document (requires wkhtmltopdf)
    html    - Standalone HTML file
    all     - All formats (default)

Examples:
    ./export-proposal.sh proposal.md
    ./export-proposal.sh proposal.md docx
    ./export-proposal.sh ./proposals/client-proposal.md pdf

Dependencies:
    - pandoc (required)
    - wkhtmltopdf (optional, for PDF)
    - mermaid-cli (optional, for diagrams)

Install dependencies:
    apt-get install pandoc wkhtmltopdf
    npm install -g @mermaid-js/mermaid-cli
EOF
}

# Main entry point
main() {
    if [ $# -eq 0 ] || [ "$1" == "-h" ] || [ "$1" == "--help" ]; then
        show_help
        exit 0
    fi
    
    check_dependencies
    export_proposal "$@"
}

main "$@"
