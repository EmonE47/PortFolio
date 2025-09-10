window.addEventListener('scroll', () => {
    const hero = document.getElementById('home');
    const heroImage = hero.querySelector('.hero-image');
    const heroContent = hero.querySelector('.hero-content');

    window.addEventListener('scroll', () => {
        const scrollY = window.scrollY;
        const heroHeight = hero.offsetHeight;
        const opacityValue = Math.max(1 - scrollY / heroHeight, 0); // Ensure opacity doesn't go below 0

        hero.style.opacity = opacityValue;
        heroImage.style.opacity = opacityValue;
        heroContent.style.opacity = opacityValue;
    });

});