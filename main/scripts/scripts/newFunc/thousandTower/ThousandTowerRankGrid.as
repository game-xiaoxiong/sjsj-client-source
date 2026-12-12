package newFunc.thousandTower
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ThousandTowerRankGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_mcQuality:MovieClip;
      
      private var m_txtRank:F_label;
      
      private var m_txtPlayerName:F_label;
      
      private var m_txtLayer:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_data:Object;
      
      private var m_soulIcon:Vector.<ResetBitmap>;
      
      private var m_soulQuality:Vector.<MovieClip>;
      
      public function ThousandTowerRankGrid(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtRank = new F_label(m_content["fla_txtRank"] as TextField);
         m_txtPlayerName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtPlayerName.textField.mouseEnabled = true;
         m_txtPlayerName.textField.selectable = false;
         m_txtPlayerName.textField.addEventListener("click",onShowOption);
         m_txtLayer = new F_label(m_content["fla_txtLayer"] as TextField);
         m_txtTime = new F_label(m_content["fla_txtTime"] as TextField);
         m_content.visible = false;
         m_soulIcon = new Vector.<ResetBitmap>();
         m_soulQuality = new Vector.<MovieClip>();
         i = 1;
         while(i < 5)
         {
            m_soulAvatar = new ResetBitmap();
            (m_content["fla_mcSoul" + i]["fla_mcAvatarHolder"] as MovieClip).addChild(m_soulAvatar);
            m_soulIcon.push(m_soulAvatar);
            m_soulQuality.push(m_content["fla_mcSoul" + i]["fla_mcGridBackGround"]);
            i = Number(i) + 1;
         }
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data.pid;
            _loc2_.name = m_data.playerName;
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc3_:SoulAvatarData = null;
         var _loc4_:int = 0;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_data = param1;
         m_content.visible = true;
         this.m_txtRank.text = param1.rank.toString();
         this.m_txtPlayerName.htmlText = getPlayerLink(m_data.playerName);
         this.m_txtLayer.text = param1.layer.toString();
         this.m_txtTime.text = param1.time + "秒";
         var _loc5_:Array = param1.souls;
         _loc4_ = 0;
         while(_loc4_ < m_soulIcon.length)
         {
            _loc2_ = _loc5_[_loc4_];
            if(_loc2_ && _loc2_.length > 0)
            {
               _loc3_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc2_[0]);
               if(_loc3_)
               {
                  m_soulIcon[_loc4_].getBitmapDataByStr(_loc3_.smallCircleBattleAvatar,15);
               }
               this.m_soulIcon[_loc4_].visible = true;
               this.m_soulQuality[_loc4_].gotoAndStop(_loc2_[1]);
            }
            else
            {
               this.m_soulIcon[_loc4_].visible = false;
               this.m_soulQuality[_loc4_].gotoAndStop(1);
            }
            _loc4_++;
         }
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
   }
}

