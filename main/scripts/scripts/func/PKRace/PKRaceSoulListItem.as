package func.PKRace
{
   import control.data.DataSoulAvatarControl;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.base.BitmapNumber;
   import ui.profile.PKClock;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class PKRaceSoulListItem
   {
      
      private var m_index:int;
      
      private var m_txtName:F_label;
      
      private var m_shadow:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var m_data:SoulSlotData;
      
      private var m_order:PKClock;
      
      private var m_countBitmap:BitmapNumber;
      
      private var m_mcIndex:MovieClip;
      
      private var m_content:MovieClip;
      
      private var m_mcBan:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      public function PKRaceSoulListItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         init();
      }
      
      private function init() : void
      {
         m_txtName = new F_label(m_content["fla_mcName"] as TextField);
         m_shadow = m_content["fla_mcShadow"] as MovieClip;
         m_shadow.visible = false;
         m_mcBan = m_content["fla_mcBan"] as MovieClip;
         m_mcAvatarHolder = m_content["fla_mcAvatarHolder"] as MovieClip;
         m_avatar = new F_soulFrame(m_mcAvatarHolder,true);
         m_mcIndex = m_content["fla_mcIndex"] as MovieClip;
         m_mcIndex.gotoAndStop(m_index);
      }
      
      public function resetSoulData(param1:SoulSlotData = null) : void
      {
         var _loc2_:Boolean = false;
         m_mcBan.visible = false;
         m_data = param1;
         m_txtName.text = "";
         m_shadow.visible = m_data == null;
         m_avatar.visible = m_data != null;
         m_mcAvatarHolder.filters = null;
         if(m_data)
         {
            m_txtName.text = DataSoulAvatarControl.getInstance().getSoulAvata(m_data.ball.itemId).name;
            if(m_data.ball.soulSkinItem > 0)
            {
               m_avatar.resetSoul(m_data.ball.id,m_data.ball.soulSkinItem);
            }
            else
            {
               m_avatar.resetSoul(m_data.ball.avatarResId,m_data.ball.soulSkinItem);
            }
            _loc2_ = PKRaceControl.getInstance().checkSoulIsBaned(m_data.ball.itemId);
            m_mcBan.visible = _loc2_;
            if(_loc2_)
            {
               m_mcAvatarHolder.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
      }
   }
}

