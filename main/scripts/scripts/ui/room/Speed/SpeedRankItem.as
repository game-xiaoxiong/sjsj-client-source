package ui.room.Speed
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.TextFieldUtil;
   
   public class SpeedRankItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textName:F_label;
      
      private var m_soulIcon:Vector.<F_absGrid>;
      
      private var m_item:SpeedRankItemData;
      
      public function SpeedRankItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_absGrid = null;
         m_textName = new F_label(m_content["fla_textPlayerName"] as TextField);
         m_textName.text = "";
         m_soulIcon = new Vector.<F_absGrid>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new F_absGrid(_loc2_,m_content["fla_mcIcon" + _loc2_] as MovieClip);
            (m_content["fla_mcIcon" + _loc2_] as MovieClip).mouseEnabled = false;
            (m_content["fla_mcIcon" + _loc2_] as MovieClip).mouseChildren = false;
            m_soulIcon.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function setData(param1:SpeedRankItemData) : void
      {
         var _loc3_:int = 0;
         var _loc2_:* = null;
         var _loc4_:PropBaseData = null;
         m_item = param1;
         if(!param1)
         {
            m_textName.text = "";
            m_textName.textField.filters = [];
            _loc3_ = 0;
            while(_loc3_ < 4)
            {
               (m_soulIcon[_loc3_] as F_absGrid).removeIcon();
               _loc3_++;
            }
            return;
         }
         if(param1.vip_status == 1 || param1.vip_status == 3)
         {
            m_textName.htmlText = TextFieldUtil.getHtmlFont(param1.playerName);
            m_textName.textField.filters = TextFieldUtil.VipBorder;
         }
         else
         {
            m_textName.htmlText = param1.playerName;
            m_textName.textField.filters = [];
         }
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc4_ = param1.getSoul(_loc3_);
            if(!_loc4_)
            {
               (m_soulIcon[_loc3_] as F_absGrid).removeIcon();
            }
            else
            {
               (m_soulIcon[_loc3_] as F_absGrid).addOrUpdateIcon(_loc4_);
            }
            _loc3_++;
         }
      }
   }
}

