package func.barracks.godCamp.ui
{
   import control.load.ResetBitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.godCamp.GodCampControl;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class GodCampIconHolder extends CommonSubUI
   {
      
      private var m_holderDic:Array;
      
      private var m_resetBmpIndexDic:Array;
      
      private var m_resetBmpDic:Array;
      
      public function GodCampIconHolder(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function checkCanSave() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:GodCampIconConfigDataItem = null;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = GodCampIconConfigData.getInstance().getItem(m_resetBmpIndexDic[_loc1_]);
            if(_loc2_)
            {
               if(GodCampControl.getInstance().myGodCampIconData.checkCanUse(_loc2_) != 0)
               {
                  return false;
               }
            }
            _loc1_++;
         }
         return true;
      }
      
      public function get resetBmpIndexDic() : Array
      {
         return m_resetBmpIndexDic;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:ResetBitmap = null;
         super.abs_initChildrenName();
         m_holderDic = [];
         m_resetBmpDic = [];
         m_resetBmpIndexDic = [];
         var _loc3_:Array = ["","Beijing","Bianjie","Xiangzheng","Zimu"];
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = new ResetBitmap();
            (m_content["fla_mc" + _loc3_[_loc1_]] as MovieClip).addChild(_loc2_);
            m_holderDic[_loc1_] = _loc2_;
            _loc1_++;
         }
      }
      
      public function setIcon(param1:int, param2:GodCampIconConfigDataItem) : void
      {
         var _loc3_:* = null;
         if(param2 == null)
         {
            (m_holderDic[param1] as ResetBitmap).getBitmapDataByStr("");
            return;
         }
         m_resetBmpIndexDic[param2.iconType] = param2.id;
         (m_holderDic[param2.iconType] as ResetBitmap).getBitmapDataByStr(param2.res);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

