new Phaser.Game(1360, 768, Phaser.AUTO, 'game', {preload: preload, create: create})
        function preload(){     // a ordem de carregamento não importa!
            this.load.image('paisagem', '../assets/images/landscape.jpeg')
            this.load.image('sol', '../assets/images/sol.png')
            this.load.image('vegetal', '../assets/images/flor.png')
            this.load.image('heroi', '../assets/images/ovelha.png')
        }
        function create(){      //a ordem de criação/exibição importa!
            this.add.image(0,0,'paisagem')
            this.add.image(0,0,'sol')
            this.add.image(500,500,'vegetal')
            this.add.image(1000,500,'heroi')
        }