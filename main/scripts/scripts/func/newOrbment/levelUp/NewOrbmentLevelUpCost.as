package func.newOrbment.levelUp
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import uiComponent.text.F_label;
   
   public class NewOrbmentLevelUpCost
   {
      
      private var m_content:MovieClip;
      
      private var m_mcType:MovieClip;
      
      private var m_textCost:F_label;
      
      private var m_txtPointName:F_label;
      
      public function NewOrbmentLevelUpCost(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_mcType = m_content["fla_mcType"] as MovieClip;
         m_mcType.stop();
         m_textCost = new F_label(m_content["fla_textCost"] as TextField);
         if(m_content["fla_textName"])
         {
            m_txtPointName = new F_label(m_content["fla_textName"] as TextField);
         }
         m_textCost.text = "  x 0";
      }
      
      public function set x(param1:Number) : void
      {
         m_content.x = param1;
      }
      
      public function set y(param1:Number) : void
      {
         m_content.y = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function resetData(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = param1 / 1000;
         m_mcType.gotoAndStop(_loc4_);
         if(m_txtPointName && _loc4_ > 0 && _loc4_ < OrbmentModule.STONE_LIMIT_NAME.length)
         {
            m_txtPointName.text = OrbmentModule.STONE_LIMIT_NAME[_loc4_];
         }
         if(param3 == 0)
         {
            _loc5_ = OrbmentModule.getInstance().getItemNum(param1);
            if(param2 <= _loc5_)
            {
               m_textCost.htmlText = "<font color=\'#00ff00\'>" + param2 + "/" + _loc5_ + "</font>";
            }
            else
            {
               m_textCost.htmlText = "<font color=\'#ff0000\'>" + param2 + "</font><font color=\'#00ff00\'>/" + _loc5_ + "</font>";
            }
         }
         else
         {
            m_textCost.htmlText = "  <font color=\'#00ff00\'>x" + param2 + "</font>";
         }
      }
   }
}

