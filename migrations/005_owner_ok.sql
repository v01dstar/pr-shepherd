-- DESIGN §5.2: registering a PR is the owner's OK to merge it. Each registration records who gave it, how the
-- request was authenticated (register_token | github_token | slack) and when: {by, via, at}. Null = registered
-- before this rule; the PR keeps asking until it is registered again.
alter table prs add column owner_ok jsonb;
