# Instructions pour les agents

La branche `main` porte les directives communes de référence. Les lire
également lors d'un travail sur une autre branche, depuis son worktree
ou avec `git show main:AGENTS.md`. Lire les modules suivants sur `main` :

- [Dialogue](agents/common/dialogue.md) : travail ordinaire.
- [Markdown](agents/common/markdown.md) : rédaction.
- [Journal](agents/common/journal.md) : continuité et traçabilité.
- [Tâches](agents/common/task.md) : uniquement sur demande explicite.

Commencer par la solution la plus simple, en exposer les limites et ne la
complexifier que si celles-ci sont inacceptables. Préférer les traitements
déterministes, les commandes reproductibles et les contrôles utiles.

Travailler sur les branches datées désignées par Thierry. Réserver `main`
aux états partageables ; ne le modifier que sur demande explicite.
Ne pas écraser les changements concurrents. Vérifier la branche et son état
avant toute publication. Demander l'accord avant les commits et pushes
non explicitement demandés ; ne pas engager de dépenses sans autorisation.
