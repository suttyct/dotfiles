═══════════════════════════════════════════
               F A B R I C
═══════════════════════════════════════════
# fabric-ai cheatsheet

AI pattern pipeline tool. Auth: OpenAI Codex (ChatGPT Plus — no API key).
Command on this machine: fabric-ai  (alias: fabric)

## Basic syntax
  echo "text"      | fabric-ai -p <pattern>       pipe text into a pattern
  cat file.md      | fabric-ai -p <pattern>       pipe a file
  fabric-ai -y "https://youtube.com/..." -p <pattern>   YouTube video → pattern
  fabric-ai -p <pattern> -s                       stream output live
  fabric-ai -p <pattern> -c                       copy result to clipboard
  fabric-ai -p <pattern> -o out.md                save result to file
  fabric-ai -l                                    list all patterns
  fabric-ai --readpattern <pattern>               print a pattern's system prompt
  fabric-ai -p suggest_pattern                    not sure which pattern? ask this

## Flags
  -p <pattern>          choose a pattern
  -s                    stream output (see it as it generates)
  -c                    copy output to clipboard
  -o <file>             save output to file
  -m <model>            override model (default: gpt-5.5)
  -t <0.0-1.0>          temperature (default: 0.7)
  -l                    list all available patterns
  -y <url>              pull YouTube transcript and feed to pattern
  --readpattern <pat>   show what a pattern does (its system prompt)

## Essential daily patterns

### Writing & Editing
  improve_writing        polish any text — clarity, grammar, style preserved
  fix_typos              correct all typos, spelling, grammar, punctuation
  humanize               rewrite AI text to sound natural and human
  improve_academic_writing  refine to formal academic voice
  clean_text             fix bad line breaks and formatting without changing content
  translate              translate to any language (append: "to Spanish")
  write_essay            write an essay in a specified author's style
  write_essay_pg         write essay in Paul Graham's style
  tweet                  craft a tweet within 280 characters

### Summarization
  summarize              structured Markdown summary — key points + takeaways
  summarize_meeting      extract decisions and action items from a meeting transcript
  create_micro_summary   single 20-word sentence summary
  create_5_sentence_summary  nested summaries at 5 depth levels
  youtube_summary        structured summary of a YouTube video with timestamps
  summarize_git_diff     commit-message-style summary of a git diff
  summarize_newsletter   extract meaningful stories from a newsletter

### Extraction
  extract_wisdom         mine content: ideas, insights, quotes, habits, recommendations
  extract_insights       most surprising and powerful insights in 8-word bullets
  extract_ideas          full graph of all ideas and concepts in content
  extract_article_wisdom summaries, ideas, quotes from article content
  extract_recommendations  pull explicit and implied practical recommendations
  extract_main_idea      identify the single most surprising idea
  extract_predictions    pull all predictions made in content
  extract_quotes         all quotes and aphorisms with attribution
  extract_references     all books, papers, and learning sources mentioned
  extract_recipe         extract a recipe with steps, difficulty, and timing

### Analysis
  analyze_prose          rate writing for novelty, clarity, messaging + suggestions
  analyze_paper          research paper findings, methodology, and rigor
  analyze_claims         rate truth claims with supporting/counter evidence
  analyze_debate         neutrally map all claims from a debate transcript
  analyze_risk           third-party vendor risk assessment
  analyze_logs           find patterns and anomalies in server logs
  compare_and_contrast   compare a list of items in a concise markdown table
  find_logical_fallacies identify logical fallacies by type in any argument
  get_wow_per_minute     rate content density of insight per minute

### Code & Dev
  explain_code           explain what code does in plain language
  review_code            comprehensive code review with issues and improvements
  create_coding_feature  generate secure code for a new feature
  create_git_diff_commit generate git add + commit commands from a diff
  write_pull-request     write a thorough PR description from a git diff
  summarize_git_diff     concise commit message from a git diff
  create_prd             transform a product idea into a requirements document
  create_design_document detailed software design document from a description
  explain_docs           turn complex documentation into clearer instructions

### Security
  analyze_malware        deep malware analysis — IOCs, MITRE ATT&CK, Yara rules
  analyze_threat_report  extract key insights from threat reports
  create_stride_threat_model  STRIDE threat model from a system design doc
  create_threat_scenarios  most likely attack scenarios for a system
  write_semgrep_rule     write a Semgrep rule for a code pattern
  write_nuclei_template_rule  write a Nuclei YAML template for a vulnerability
  create_sigma_rules     translate TTPs into Sigma detection rules
  extract_ctf_writeup    step-by-step CTF writeup from technical content

### Productivity
  create_keynote         TED-quality keynote structure from any input
  create_slides          presentation slideshow outline from a document
  create_quiz            generate review questions at a specified student level
  create_flash_cards     create study flashcards for key concepts
  to_flashcards          Anki-compatible flashcards using minimum info principle
  transcribe_minutes     extract action items from a meeting transcript
  create_recursive_outline  decompose any project into hierarchical sub-tasks
  check_agreement        review a contract and surface gotchas
  create_newsletter_entry  condense an article to under 70 words

### Visualization
  create_mermaid_visualization   convert ideas into Mermaid diagram syntax
  create_markmap_visualization   convert ideas into a Markmap mind-map
  create_visualization           ASCII art diagram of any concept

### AI / Prompting
  improve_prompt         rewrite an LLM prompt using best practices
  suggest_pattern        recommend the right Fabric pattern for your goal
  create_pattern         create a new Fabric pattern with proper structure
  raw_query              no formatting — pass input straight to the AI

### Critical Thinking
  check_falsifiability   evaluate claims for scientific falsifiability
  find_hidden_message    uncover overt vs. covert messages in text
  detect_mind_virus      identify manipulative ideas that spread by disabling reason
  create_better_frame    find positive mental reframes for negative situations

### Personal Coaching (TELOS file patterns — t_ prefix)
  t_find_blindspots         identify thinking blindspots in your journal/goals
  t_find_negative_thinking  spot negative patterns in your writing
  t_find_neglected_goals    find goals you haven't worked on recently
  t_give_encouragement      motivating encouragement based on your progress
  t_threat_model_plans      threat-model your life plan for what could go wrong
  t_year_in_review          8-bullet summary of your year's accomplishments

## Power combos
  # Summarize a YouTube video
  fabric-ai -y "https://youtube.com/watch?v=..." -p youtube_summary

  # Extract wisdom + stream + copy to clipboard
  echo "$(cat article.md)" | fabric-ai -p extract_wisdom -s -c

  # Review code and save to file
  cat mycode.py | fabric-ai -p review_code -o review.md

  # Generate a commit message from staged diff
  git diff --staged | fabric-ai -p summarize_git_diff

  # Write a PR description
  git diff main...HEAD | fabric-ai -p write_pull-request

  # Don't know which pattern to use?
  echo "I want to find the key insights from a podcast transcript" \
    | fabric-ai -p suggest_pattern

  # Polish your writing and copy to clipboard
  cat draft.md | fabric-ai -p improve_writing -c

  # Analyze a threat report PDF (paste text)
  pbpaste | fabric-ai -p analyze_threat_report

## Config
  Config location:       ~/.config/fabric/.env
  Patterns location:     ~/.config/fabric/patterns/
  Default vendor:        Codex (ChatGPT Plus, no API key)
  Default model:         gpt-5.5
  Re-run setup:          fabric-ai --setup
