package uiComponent.movieClip
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   
   public class F_soulFrame
   {
      
      private var m_frame:MovieClip;
      
      private var m_isLeft:Boolean;
      
      private var m_soulBitmap:ResetBitmap;
      
      private var m_soulId:int;
      
      private var m_skinItem:int;
      
      public function F_soulFrame(param1:MovieClip, param2:Boolean)
      {
         super();
         this.m_frame = param1;
         this.m_isLeft = param2;
         this.m_soulBitmap = new ResetBitmap();
         this.m_frame.addChild(this.m_soulBitmap);
         this.m_frame.mouseEnabled = false;
         this.m_frame.mouseChildren = false;
      }
      
      public function resetSoul(param1:int, param2:int = 0) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         this.m_frame.visible = true;
         if(this.m_soulId == param1 && this.m_skinItem == param2)
         {
            return;
         }
         this.m_soulId = param1;
         this.m_skinItem = param2;
         var _loc3_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
         var _loc4_:String = _loc3_.bodyName;
         var _loc5_:int = int(_loc3_.bodyX);
         if(param2 > 0)
         {
            _loc4_ = _loc4_ + "_" + param2;
            if(Boolean(_loc3_.skinPosition))
            {
               _loc6_ = 0;
               while(_loc6_ < _loc3_.skinPosition.length)
               {
                  _loc7_ = _loc3_.skinPosition[_loc6_];
                  if(param2 == _loc7_[0])
                  {
                     _loc5_ = int(_loc7_[1]);
                     break;
                  }
                  _loc6_++;
               }
            }
         }
         if(this.m_isLeft)
         {
            if(_loc3_.bodyLeftScale == -1)
            {
               this.setAvatar(_loc4_,_loc5_,_loc3_.bodyY,-1);
            }
            else
            {
               this.setAvatar(_loc4_,_loc5_,_loc3_.bodyY,1);
            }
         }
         else if(_loc3_.bodyRightScale == -1)
         {
            this.setAvatar(_loc4_,_loc5_,_loc3_.bodyY,1);
         }
         else
         {
            this.setAvatar(_loc4_,_loc5_,_loc3_.bodyY,-1);
         }
      }
      
      public function setAvatar(param1:String, param2:int = 0, param3:int = 0, param4:int = 1) : void
      {
         this.m_soulBitmap.getBitmapDataByStr(param1);
         this.m_soulBitmap.scaleX = param4;
         if(param4 == -1)
         {
            this.m_soulBitmap.x = 210 + param2 * param4;
            this.m_soulBitmap.y = param3;
         }
         else
         {
            this.m_soulBitmap.x = param2 * param4;
            this.m_soulBitmap.y = param3;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_frame.visible = param1;
      }
   }
}

