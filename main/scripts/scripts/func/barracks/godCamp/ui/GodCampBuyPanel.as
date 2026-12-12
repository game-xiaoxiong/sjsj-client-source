package func.barracks.godCamp.ui
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.godCamp.GodCampControl;
   import ui.prompt.PromptControl;
   
   public class GodCampBuyPanel extends GodCampBasePanel
   {
      
      private var m_txtResArr:Array = [];
      
      private var m_costArr:Array = [];
      
      private var m_iconArr:Array = [];
      
      private var m_iconHolderVec:Vector.<ResetBitmap>;
      
      private var m_resNumDic:Dictionary = new Dictionary();
      
      private var m_btnBuy:SimpleButton;
      
      private var m_canBuy:Boolean = true;
      
      public function GodCampBuyPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function get iconArr() : Array
      {
         return m_iconArr;
      }
      
      public function set iconArr(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:GodCampIconConfigDataItem = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         m_iconArr = param1;
         resetDic();
         _loc4_ = 1;
         while(_loc4_ < m_iconArr.length)
         {
            _loc2_ = GodCampIconConfigData.getInstance().getItem(m_iconArr[_loc4_]);
            if(_loc2_ && GodCampControl.getInstance().myGodCampIconData.checkCanUse(_loc2_) != 0)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc2_.cost.length)
               {
                  _loc3_ = int(m_resNumDic[_loc2_.cost[_loc5_]["resId"]]);
                  m_resNumDic[_loc2_.cost[_loc5_]["resId"]] = _loc3_ + int(_loc2_.cost[_loc5_]["resNum"]);
                  _loc5_++;
               }
            }
            _loc4_++;
         }
         m_costArr = [];
         for(var _loc6_ in m_resNumDic)
         {
            m_costArr.push({
               "resId":_loc6_,
               "resNum":m_resNumDic[_loc6_]
            });
         }
      }
      
      private function resetDic() : void
      {
         m_resNumDic[34] = 0;
         m_resNumDic[33] = 0;
         m_resNumDic[36] = 0;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:ResetBitmap = null;
         super.abs_initChildrenName();
         m_btnBuy = m_mainView["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuyClick);
         m_iconHolderVec = new Vector.<ResetBitmap>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = new ResetBitmap();
            _loc2_.scaleX = 0.5;
            _loc2_.scaleY = 0.5;
            m_iconHolderVec.push(_loc2_);
            (m_mainView["fla_mc" + _loc1_] as MovieClip).addChild(_loc2_);
            _loc1_++;
         }
         m_txtResArr[34] = m_mainView["fla_txtFood"];
         m_txtResArr[33] = m_mainView["fla_txtStone"];
         m_txtResArr[36] = m_mainView["fla_txtGodStone"];
         resetDic();
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         if(m_canBuy)
         {
            GodCampControl.getInstance().requestBuyAndUseIcon(m_iconArr);
            this.hide();
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("神军营仓库资源不足");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp";
         mainViewClass = "GodCamp_Buy_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:GodCampIconConfigDataItem = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         super.updateWhenShow();
         _loc5_ = 0;
         while(_loc5_ < m_iconHolderVec.length)
         {
            m_iconHolderVec[_loc5_].getBitmapDataByStr("");
            _loc5_++;
         }
         var _loc1_:int = 0;
         _loc6_ = 1;
         while(_loc6_ <= 4)
         {
            _loc8_ = GodCampIconConfigData.getInstance().getItem(m_iconArr[_loc6_]);
            if(_loc8_ && GodCampControl.getInstance().myGodCampIconData.checkCanUse(_loc8_) != 0)
            {
               m_iconHolderVec[_loc1_].getBitmapDataByStr(_loc8_.res);
               _loc1_++;
            }
            _loc6_++;
         }
         for each(var _loc7_:TextField in m_txtResArr)
         {
            _loc7_.textColor = 16777215;
            _loc7_.text = "--";
         }
         var _loc3_:Array = m_costArr;
         m_canBuy = true;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = int(_loc3_[_loc4_]["resId"]);
            (m_txtResArr[_loc2_] as TextField).text = _loc3_[_loc4_]["resNum"] + "/" + m_funcData.getRes(_loc2_);
            if(_loc3_[_loc4_]["resNum"] <= m_funcData.getRes(_loc2_))
            {
               (m_txtResArr[_loc2_] as TextField).textColor = 16777215;
            }
            else
            {
               (m_txtResArr[_loc2_] as TextField).textColor = 16711680;
               m_canBuy = false;
            }
            _loc4_++;
         }
      }
   }
}

