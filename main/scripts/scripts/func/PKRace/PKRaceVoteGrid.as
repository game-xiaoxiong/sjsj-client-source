package func.PKRace
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PKRaceVoteGrid extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_descTxt:F_label;
      
      private var m_nameTxt:F_label;
      
      private var m_mcHoder:F_absGrid;
      
      private var m_checkBox:CheckBoxProxy;
      
      private var m_type:int = 1;
      
      private var m_soulId:int;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_icon:MovieClip;
      
      public function PKRaceVoteGrid(param1:MovieClip, param2:int)
      {
         super();
         m_view = param1;
         m_type = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_nameTxt = new F_label(m_view["fla_soulName"]);
         m_descTxt = new F_label(m_view["fla_txtDesc"]);
         m_mcHoder = new F_absGrid(1,m_view["fla_mcIconHolder"]);
         var _loc1_:MovieClip = m_view["fla_mcCheckBox"] as MovieClip;
         _loc1_.visible = m_type != 1;
         if(m_type != 1)
         {
            m_checkBox = new CheckBoxProxy(_loc1_);
            m_checkBox.select = false;
            m_checkBox.addEventListener("click",onCheckBoxClick);
         }
         m_soulAvatar = new ResetBitmap();
         m_icon = m_view["fla_mcIconHolder"] as MovieClip;
         m_icon.addChild(m_soulAvatar);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(PKRaceControl.getInstance().checkSoulVoted(m_soulId))
         {
            m_checkBox.select = true;
            PromptControl.getInstance().autoDestroyText("你已投过票了");
         }
         else
         {
            if(m_checkBox.select == true)
            {
               _loc2_ = int(PKRaceControl.getInstance().selectVoteList.length);
               if(PKRaceControl.getInstance().channel == 2)
               {
                  _loc2_ = int(PKRaceControl.getInstance().pkSelectVoteList.length);
               }
               if(_loc2_ > 3)
               {
                  PromptControl.getInstance().autoDestroyText("选择武魂个数不能超过3个");
                  m_checkBox.select = false;
                  return;
               }
            }
            PKRaceControl.getInstance().updateSelectSoulVote(m_soulId,m_checkBox.select);
         }
      }
      
      public function setData(param1:int, param2:String) : void
      {
         var _loc5_:Boolean = false;
         var _loc4_:Boolean = false;
         m_view.visible = true;
         m_soulId = param1;
         m_checkBox.select = false;
         var _loc3_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
         m_nameTxt.text = "";
         if(_loc3_)
         {
            m_soulAvatar.scaleX = 0.6;
            m_soulAvatar.scaleY = 0.6;
            m_soulAvatar.x = 2;
            m_soulAvatar.y = 2;
            m_soulAvatar.getBitmapDataByStr(_loc3_.avatarName,15);
            m_nameTxt.text = _loc3_.name;
         }
         m_descTxt.htmlText = param2 + "<font size=\'13px\'>票</font>";
         if(m_type != 1)
         {
            _loc5_ = !PKRaceControl.getInstance().checkVoted();
            m_checkBox.visible = _loc5_;
            if(!_loc5_)
            {
               _loc4_ = PKRaceControl.getInstance().checkSoulVoted(param1);
               m_checkBox.visible = _loc4_;
               m_checkBox.select = _loc4_;
            }
         }
      }
      
      public function clear() : void
      {
         m_view.visible = false;
      }
   }
}

