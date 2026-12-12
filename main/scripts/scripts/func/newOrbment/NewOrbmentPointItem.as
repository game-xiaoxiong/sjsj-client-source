package func.newOrbment
{
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import uiComponent.text.F_label;
   
   public class NewOrbmentPointItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcPointType:MovieClip;
      
      private var m_txtPointCount:F_label;
      
      private var m_txtPointName:F_label;
      
      private var m_currentType:int = 0;
      
      public function NewOrbmentPointItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mcPointType = m_content["fla_mcType"] as MovieClip;
         m_mcPointType.stop();
         m_txtPointCount = new F_label(m_content["fla_textCount"] as TextField);
         if(m_content["fla_textName"])
         {
            m_txtPointName = new F_label(m_content["fla_textName"] as TextField);
         }
      }
      
      public function getPointTypeMc() : MovieClip
      {
         return m_mcPointType;
      }
      
      public function set type(param1:int) : void
      {
         if(m_currentType != param1)
         {
            m_currentType = param1;
            m_mcPointType.gotoAndStop(m_currentType);
            if(m_txtPointName && param1 > 0 && param1 < OrbmentModule.STONE_LIMIT_NAME.length)
            {
               m_txtPointName.text = OrbmentModule.STONE_LIMIT_NAME[param1];
            }
         }
      }
      
      public function set count(param1:int) : void
      {
         if(param1 <= 0)
         {
            m_content.visible = false;
         }
         else
         {
            m_content.visible = true;
            m_txtPointCount.text = "x" + param1.toString();
         }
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
         m_content.visible = param1;
      }
      
      public function setTypeAndCount(param1:int, param2:int, param3:int = 0) : void
      {
         if(m_currentType != param1)
         {
            m_currentType = param1;
            m_mcPointType.gotoAndStop(m_currentType);
         }
         if(param3 == 0)
         {
            m_txtPointCount.htmlText = "<font color = \'#ffff00\'>x" + (param2 + param3) + "</font>";
            m_txtPointCount.textField.filters = [new GlowFilter(0,1,2,2,10)];
         }
         else if(param3 > 0)
         {
            m_txtPointCount.htmlText = "<font color = \'#00ff00\'>x" + (param2 + param3) + "</font>";
            m_txtPointCount.textField.filters = [new GlowFilter(0,1,2,2,10)];
         }
         else if(param3 < 0)
         {
            m_txtPointCount.htmlText = "<font color = \'#ff0000\'>x" + (param2 + param3) + "</font>";
            m_txtPointCount.textField.filters = [new GlowFilter(0,1,2,2,10)];
         }
      }
      
      public function setTypeAndCountAndOwn(param1:int, param2:int, param3:int) : void
      {
         if(param2 <= 0)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_mcPointType.gotoAndStop(param1);
         if(m_txtPointName && param1 > 0 && param1 < OrbmentModule.STONE_LIMIT_NAME.length)
         {
            m_txtPointName.text = OrbmentModule.STONE_LIMIT_NAME[param1];
         }
         if(param3 < param2)
         {
            m_txtPointCount.htmlText = "<font color=\'#ff0000\'>" + param3 + "</font>/" + param2;
         }
         else
         {
            m_txtPointCount.htmlText = "<font color=\'#00ff00\'>" + param3 + "/" + param2 + "</font>";
         }
      }
   }
}

