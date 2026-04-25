// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

document.addEventListener("turbo:load", () => {
  const dropdownBtn = document.getElementById("user-dropdown-btn");
  const dropdownMenu = document.querySelector(".dropdown-menu");

  if (dropdownBtn && dropdownMenu) {
    dropdownBtn.addEventListener("click", (e) => {
      e.stopPropagation(); // 親要素へのイベント伝播を防止
      dropdownMenu.classList.toggle("show");
    });

    // 画面の他の場所をクリックした時にメニューを閉じる
    document.addEventListener("click", () => {
      dropdownMenu.classList.remove("show");
    });
  }
});

// ページが読み込まれた時（移動した時も含む）に実行
document.addEventListener("turbo:load", () => {

  // 施設一覧のドロップダウン制御
  const dropdownButtons = document.querySelectorAll('.room-dropdown-btn');

  dropdownButtons.forEach(button => {
    button.addEventListener('click', (e) => {
      e.stopPropagation(); // 親要素へのクリック伝播を止める
      const menu = button.nextElementSibling;

      // 他の開いているメニューをすべて閉じる
      document.querySelectorAll('.room-dropdown-menu').forEach(m => {
        if (m !== menu) m.classList.remove('show');
      });

      // クリックしたメニューを表示/非表示
      menu.classList.toggle('show');
    });
  });

  // 画面のどこかをクリックしたらメニューを閉じる
  document.addEventListener('click', () => {
    document.querySelectorAll('.room-dropdown-menu').forEach(m => {
      m.classList.remove('show');
    });
  });

});

