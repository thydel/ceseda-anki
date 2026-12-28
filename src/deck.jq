# ChatGPT — projection intégrale vers le CSV Anki.
def html: @html | gsub("\r\n|\r|\n"; "<br>");
def level_tag:
  split(":")[0] | sub("\\s+$"; "") | sub(" Ier$"; " I") | gsub(" +"; "-");
def tags:
  ([.chemin[1:3][] | level_tag] | join("::")) + " " +
  (.chemin[0] | sub("^Partie "; "") | sub("\\s+$"; ""));

if length == 0 then error("corpus vide") else . end
| "#separator:comma", "#html:true", "#deck:ceseda", "#tags column:3",
  (.[] |
    [
      ([.numero] + .chemin[1:] | map(html) | join("<br>")),
      ("<a href=\"https://www.legifrance.gouv.fr/codes/article_lc/" + (.id | @html) + "\">Légifrance</a><br>" + (.html // "")),
      tags
    ] | @csv)
