//new Phaser.Game(1360, 768, 0, '', {})  // width, height, renderer, parent, state
//new Phaser.Game(700, 400, 0, '', null)
new Phaser.Game(700, 400, 0, '', {create: minhaFuncao})

function minhaFuncao(){ 
    const x = this.add.graphics(0,0)
    x.beginFill(0x00FF00)
    x.drawRect(100,100,350,200)
    x.endFill()
}