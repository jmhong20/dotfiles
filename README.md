# dotfiles

macOS 작업 환경 설정 파일. 원래 프로필 repo(`jmhong20/jmhong20`)에 섞여 있던 것을 분리해 왔다.

| 파일 | 놓일 자리 |
|---|---|
| `vimrc` | `~/.vimrc` |
| `coc-settings.json` | `~/.vim/coc-settings.json` |
| `zshrc` | `~/.zshrc` |
| `gitconfig` | `~/.gitconfig` |

**이 repo는 심볼릭 링크로 연결되어 있지 않다. 사본이다.** 분리 시점에 프로필 repo의
`vimrc`는 59줄, 실제 `~/.vimrc`는 84줄로 이미 1년 가까이 벌어져 있었다. 같은 일이 반복되지
않게 하려면 설정을 고친 뒤 여기로 다시 복사해 커밋해야 한다.

```sh
cp ~/.vimrc ~/.zshrc ~/.gitconfig .   # 이름 앞의 점을 떼고
```

적용은 반대 방향으로:

```sh
cp vimrc ~/.vimrc
cp coc-settings.json ~/.vim/coc-settings.json
```
