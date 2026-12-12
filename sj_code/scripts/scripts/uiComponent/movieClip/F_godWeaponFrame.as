package uiComponent.movieClip
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   
   public class F_godWeaponFrame
   {
      
      private var m_frame:MovieClip;
      
      private var m_soulBitmap:ResetBitmap;
      
      private var m_soulId:int;
      
      private var m_doubleShpae:Boolean;
      
      public function F_godWeaponFrame(param1:MovieClip)
      {
         super();
         this.m_frame = param1;
         this.m_soulBitmap = new ResetBitmap();
         this.m_frame.addChild(this.m_soulBitmap);
         this.m_frame.mouseEnabled = false;
         this.m_frame.mouseChildren = false;
      }
      
      public function resetSoul(param1:int, param2:Boolean = false, param3:Boolean = false) : void
      {
         this.m_frame.visible = true;
         this.m_soulId = param1;
         this.m_doubleShpae = param2;
         var _loc4_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
         if(this.m_doubleShpae)
         {
            this.setAvatar(_loc4_.godWeaponRes + "shape",_loc4_.godWeaponX,_loc4_.godWeaponY);
         }
         else
         {
            this.setAvatar(_loc4_.godWeaponRes,_loc4_.godWeaponX,_loc4_.godWeaponY);
         }
      }
      
      public function setAvatar(param1:String, param2:int = 0, param3:int = 0) : void
      {
         this.m_soulBitmap.getBitmapDataByStr(param1);
         this.m_soulBitmap.x = param2;
         this.m_soulBitmap.y = param3;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_frame.visible = param1;
      }
      
      public function set soulId(param1:int) : void
      {
         this.m_soulId = param1;
      }
   }
}

