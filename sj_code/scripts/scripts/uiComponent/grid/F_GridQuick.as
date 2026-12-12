package uiComponent.grid
{
   import flash.display.MovieClip;
   import uiComponent.text.F_label;
   
   public class F_GridQuick extends F_absGrid
   {
      
      private var m_text:F_label;
      
      private var m_comboEffect:MovieClip;
      
      private var m_showComboEffect:Boolean;
      
      public function F_GridQuick(param1:int, param2:MovieClip)
      {
         super(param1,param2);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         this.m_text = new F_label(m_grid["fla_textKeycode"]);
         this.m_comboEffect = m_grid["fla_mcComboEffect"];
         if(Boolean(this.m_comboEffect))
         {
            this.m_comboEffect.mouseChildren = false;
            this.m_comboEffect.mouseEnabled = false;
            this.m_comboEffect.visible = false;
         }
      }
      
      public function setGridText(param1:String) : void
      {
         this.m_text.text = param1;
      }
      
      public function showComboEffect(param1:Boolean = false) : void
      {
         if(Boolean(this.m_comboEffect))
         {
            if(this.m_showComboEffect != param1)
            {
               this.m_comboEffect.visible = param1;
               if(!param1)
               {
                  this.m_comboEffect.gotoAndStop(1);
               }
               else
               {
                  this.m_comboEffect.play();
               }
               this.m_showComboEffect = param1;
            }
         }
      }
   }
}

