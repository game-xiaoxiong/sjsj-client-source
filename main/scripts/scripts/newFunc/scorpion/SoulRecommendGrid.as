package newFunc.scorpion
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   
   public class SoulRecommendGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_soulId:int;
      
      public function SoulRecommendGrid(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         m_soulAvatar = new ResetBitmap();
         this.m_mcAvatarHolder = this.m_content["fla_mcAvatarHolder"] as MovieClip;
         this.m_mcAvatarHolder.addChild(this.m_soulAvatar);
         this.m_content.buttonMode = true;
      }
      
      public function resetData(param1:int) : void
      {
         var _loc2_:SoulAvatarData = null;
         m_soulId = param1;
         if(param1)
         {
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
            if(_loc2_)
            {
               m_soulAvatar.getBitmapDataByStr(_loc2_.smallCircleBattleAvatar,15);
            }
         }
         this.m_content.visible = param1;
      }
   }
}

