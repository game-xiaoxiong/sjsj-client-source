package func.orbment
{
   import control.MoneyControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   
   public class OneSepithItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textType:F_label;
      
      private var m_textCount:F_label;
      
      private var m_textCost:F_label;
      
      private var m_sepithType:ResetBitmap;
      
      public function OneSepithItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         this.initName();
      }
      
      private function initName() : void
      {
         m_textType = new F_label(m_content["fla_textType"] as TextField);
         m_textCount = new F_label(m_content["fla_textCount"] as TextField);
         m_textCost = new F_label(m_content["fla_textCost"] as TextField);
         m_sepithType = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcSepithType"] as MovieClip,m_sepithType);
      }
      
      public function resetData(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         this.m_content.visible = true;
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc4_)
         {
            this.m_textType.text = _loc4_.name;
         }
         if(param1 >= 30 && param1 < 1000)
         {
            this.m_sepithType.getBitmapDataByStr(OrbmentModule.SEPITH_NAME[param1 - 30]);
            _loc3_ = OrbmentModule.getInstance().getItemNum(param1);
            m_textCount.text = _loc3_.toString();
         }
         else if(param1 >= 1000)
         {
            if(param1 % 10 == 0)
            {
               this.m_sepithType.getBitmapDataByStr(OrbmentModule.SEPITH_NAME[int(param1 / 1000) - 1]);
            }
            else
            {
               this.m_sepithType.getBitmapDataByStr(OrbmentModule.STONE_NAME[int(param1 / 1000) - 1]);
            }
            _loc3_ = OrbmentModule.getInstance().getItemNum(param1);
            m_textCount.text = _loc3_.toString();
         }
         else
         {
            this.m_sepithType.getBitmapDataByStr("Fla_Money_Png");
            if(param1 == 2)
            {
               _loc3_ = MoneyControl.getInstance().getMoneyByType(2) + MoneyControl.getInstance().getMoneyByType(1);
            }
            else
            {
               _loc3_ = int(MoneyControl.getInstance().getMoneyByType(param1));
            }
            m_textCount.text = _loc3_.toString();
         }
         if(param2 == 0)
         {
            m_textCost.htmlText = "<font color=\'#ffffff\'>(" + param2 + ")</font>";
         }
         else if(_loc3_ >= param2)
         {
            m_textCost.htmlText = "<font color=\'#33ff00\'>(" + param2 + ")</font>";
         }
         else
         {
            m_textCost.htmlText = "<font color=\'#ff0000\'>(" + param2 + ")</font>";
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

