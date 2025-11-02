# Contributing to Professional Technical Documentation Skill

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## Code of Conduct

Be respectful, inclusive, and constructive in all interactions.

## How to Contribute

### Reporting Bugs

If you find a bug, please create an issue with:

1. **Clear title** describing the issue
2. **Description** of what happened vs. what you expected
3. **Steps to reproduce** the issue
4. **Environment details**:
   - OS (Windows/macOS/Linux)
   - Claude Code version
   - Skill version
5. **Example input** that caused the issue (if applicable)
6. **Actual output** vs. **expected output**

### Suggesting Enhancements

We welcome feature suggestions! Please create an issue with:

1. **Clear description** of the feature
2. **Use case**: Why is this needed?
3. **Proposed solution**: How should it work?
4. **Alternatives considered**: Other approaches you thought about
5. **Impact**: How this improves the skill

### Pull Requests

#### Before You Start

1. Check existing issues and PRs to avoid duplicates
2. For major changes, create an issue first to discuss
3. Fork the repository
4. Create a feature branch from `main`

#### Making Changes

1. **Branch naming**:
   - Features: `feature/description`
   - Fixes: `fix/description`
   - Docs: `docs/description`
   - Examples: `feat-add-graphql-template` or `fix-quality-checklist-typo`

2. **Commit messages**:
   ```
   type: brief description

   Longer explanation if needed

   - Bullet points for details
   - Reference issues: Fixes #123
   ```

   Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

3. **Quality standards**:
   - Maintain the 90% quality threshold philosophy
   - Follow existing template structure
   - Ensure checklist items are objective and measurable
   - Add examples for new documentation types
   - Update relevant documentation

#### Testing Your Changes

Before submitting, test your changes:

1. **For template additions**:
   - Create sample documentation using the template
   - Verify it passes the quality checklist
   - Ensure score calculation is accurate
   - Test with real-world examples

2. **For checklist modifications**:
   - Ensure criteria are objective
   - Verify scoring logic
   - Test against multiple doc types
   - Update total point count if needed

3. **For documentation updates**:
   - Check for typos and grammar
   - Verify all links work
   - Ensure examples are accurate
   - Test installation instructions

#### Submitting Pull Request

1. Push your branch to your fork
2. Create a pull request to `main`
3. Fill out the PR template completely
4. Link related issues
5. Wait for review

### Pull Request Template

Your PR should include:

```markdown
## Description
[Clear description of what this PR does]

## Motivation
[Why is this change needed?]

## Type of Change
- [ ] Bug fix (non-breaking change fixing an issue)
- [ ] New feature (non-breaking change adding functionality)
- [ ] Breaking change (fix or feature causing existing functionality to change)
- [ ] Documentation update
- [ ] Template addition/modification
- [ ] Checklist improvement

## Changes Made
- [List specific changes]
- [Include file names if relevant]

## Testing
- [ ] Tested with API documentation generation
- [ ] Tested with README generation
- [ ] Tested with architecture docs
- [ ] Validated quality checklist scoring
- [ ] All code examples work
- [ ] Links and references verified

## Documentation
- [ ] README.md updated (if needed)
- [ ] DEPLOYMENT.md updated (if needed)
- [ ] CHANGELOG.md updated
- [ ] Examples added/updated
- [ ] Comments added to complex sections

## Checklist
- [ ] My code follows the project's style guidelines
- [ ] I have performed a self-review
- [ ] I have commented my code where needed
- [ ] My changes generate no new warnings
- [ ] I have updated the documentation
- [ ] My changes maintain backward compatibility (or breaking changes are documented)
- [ ] I have tested the installation process

## Screenshots/Examples
[If applicable, add screenshots or example outputs]

## Related Issues
Fixes #[issue number]
Related to #[issue number]
```

## Project Structure

```
DocumentationSkill/
├── documentation.md       # Main skill prompt (THE core file)
├── README.md             # User-facing documentation
├── DEPLOYMENT.md         # Distribution guide
├── CONTRIBUTING.md       # This file
├── CHANGELOG.md          # Version history
├── LICENSE               # MIT License
├── install.sh            # Unix installer
└── install.bat           # Windows installer
```

## Development Guidelines

### Skill Prompt (documentation.md)

This is the heart of the project. When modifying:

1. **Maintain structure**:
   - Core Principles
   - Documentation Types
   - Process Phases
   - Templates
   - Quality Checklist
   - Best Practices

2. **Quality checklist rules**:
   - Total must be 75 points
   - Categories must remain balanced
   - Each criterion must be objective (yes/no, not subjective)
   - Minimum threshold stays at 90% (68/75 points)

3. **Template guidelines**:
   - Include all essential sections
   - Provide concrete examples
   - Show error cases
   - Specify required vs. optional sections
   - Use markdown formatting consistently

4. **Best practices**:
   - Clear, actionable guidance
   - Industry-standard references (IEC/IEEE, OpenAPI, etc.)
   - Real-world examples
   - No jargon without explanation

### Documentation Types

When adding a new documentation type:

1. Research industry standards for that type
2. Create comprehensive template with all sections
3. Include 2-3 complete examples
4. Add to "Documentation Types You Handle" list
5. Update README.md with the new type
6. Test thoroughly with real content

### Quality Checklist

When modifying the checklist:

1. **Adding criteria**:
   - Must be objective (testable)
   - Must apply broadly across doc types
   - Must improve quality meaningfully
   - Adjust category totals to maintain 75 points

2. **Removing criteria**:
   - Justify why it's not valuable
   - Adjust scoring accordingly
   - Update documentation

3. **Reorganizing categories**:
   - Keep logical groupings
   - Maintain point balance
   - Update all references

## Version Strategy

We use [Semantic Versioning](https://semver.org/):

- **MAJOR** (X.0.0): Breaking changes
  - Changing checklist structure
  - Removing documentation types
  - Changing output format significantly

- **MINOR** (0.X.0): New features, backward compatible
  - Adding documentation types
  - Enhancing templates
  - Adding checklist items (if total stays 75)

- **PATCH** (0.0.X): Bug fixes
  - Typo corrections
  - Example fixes
  - Documentation clarifications

## Changelog Guidelines

Update `CHANGELOG.md` with every PR:

```markdown
## [Unreleased]

### Added
- New GraphQL API documentation template
- Additional security checklist items

### Changed
- Improved clarity in README installation section
- Enhanced API template with more examples

### Fixed
- Typo in quality checklist
- Broken link in DEPLOYMENT.md

### Removed
- Outdated reference to deprecated standard
```

## Review Process

1. **Automated checks** (if set up):
   - Markdown linting
   - Link validation
   - File structure verification

2. **Manual review**:
   - Code quality and consistency
   - Documentation completeness
   - Example accuracy
   - Backward compatibility

3. **Acceptance criteria**:
   - All tests pass (if applicable)
   - Documentation updated
   - No breaking changes (or clearly documented)
   - Follows contribution guidelines
   - Approved by maintainer

## Recognition

Contributors will be:
- Listed in CHANGELOG.md for their contributions
- Credited in release notes
- Added to GitHub contributors page automatically

## Questions?

- Check existing [Issues](https://github.com/behartless67-a11y/DocumentationSkill/issues)
- Create a new issue with your question
- Reference relevant documentation

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for helping make technical documentation better for everyone! 🚀
