class Televisão: 
    def __init__ (self, canalInicial=2, min=2, max=14): 
        self.ligada = False 
        self.canal = canalInicial 
        self.cmin = min 
        self.cmax = max 
    def muda_canal_para_baixo(self): 
        if(self.canal -1 > self.cmin): 
            self.canal -= 1 
        else:
             self.canal=self.cmax
    def muda_canal_para_cima(self): 
        if(self.canal + 1 < self.cmax): 
            self.canal += 1 
        else:
            self.canal=self.cmin

# tv=Televisão(l,99) 
# for x in range(0,120): 
#     tv.muda_canal_para_cima() 
# print(tv.canal) 
# for x in range(0,120): 
#     tv.muda_canal_para_baixo() 
# print(tv.canal)


tv=Televisão(canalInicial= 14)
tv.muda_canal_para_cima()
print(tv.canal)


