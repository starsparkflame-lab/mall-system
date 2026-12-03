const base = {
    get() {
        return {
            url : "http://localhost:8080/springbootr3e34gsk/",
            name: "springbootr3e34gsk",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/springbootr3e34gsk/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "零食商城"
        } 
    }
}
export default base
