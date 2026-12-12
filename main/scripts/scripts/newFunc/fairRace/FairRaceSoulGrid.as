package newFunc.fairRace
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   public class FairRaceSoulGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_lv:TextField;
      
      private var m_soulId:int;
      
      public function FairRaceSoulGrid(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         m_soulAvatar = new ResetBitmap();
         this.m_mcAvatarHolder = this.m_content["fla_mcAvatarHolder"] as MovieClip;
         this.m_mcAvatarHolder.addChild(this.m_soulAvatar);
         this.m_lv = this.m_content["fla_txtLv"] as TextField;
         this.m_content.buttonMode = true;
      }
      
      public function resetData(param1:int, param2:int) : void
      {
         var _loc3_:SoulAvatarData = null;
         m_soulId = param2;
         if(param2)
         {
            _loc3_ = DataSoulAvatarControl.getInstance().getSoulAvata(param2);
            if(_loc3_)
            {
               m_soulAvatar.getBitmapDataByStr(_loc3_.smallCircleBattleAvatar,15);
               this.m_lv.text = "lv." + param1;
            }
         }
         this.m_mcAvatarHolder.visible = param2;
         this.m_lv.visible = param2;
      }
   }
}

