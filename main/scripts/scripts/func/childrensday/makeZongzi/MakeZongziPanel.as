package func.childrensday.makeZongzi
{
   import control.HintTextControl;
   import control.gp.GPControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.childrensday.ChildrensDayData;
   import func.childrensday.ChildrensDayModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.DisplayTool;
   
   public class MakeZongziPanel
   {
      
      public static const COST_COUNT:int = 4;
      
      public static const ITEM_COUNT:int = 4;
      
      public static const PLACE_COUNT:int = 4;
      
      public static const MATERIAL_COUNT:int = 8;
      
      private var m_content:MovieClip;
      
      private var m_mcCostVec:Vector.<F_absGrid>;
      
      private var m_mcMake:MovieClip;
      
      private var m_mcItemVec:Vector.<F_absGrid>;
      
      private var m_btnGPMake:F_button;
      
      private var m_btnMake:F_button;
      
      private var m_mcPlaceVec:Vector.<OnePlaceToGo>;
      
      private var m_mcMaterialVec:Vector.<OneMeterialItem>;
      
      private var m_cost:int = -1;
      
      private var m_makeSuccess:int = -1;
      
      public function MakeZongziPanel(param1:MovieClip)
      {
         var _loc3_:int = 0;
         var _loc2_:F_absGrid = null;
         var _loc4_:PropBaseData = null;
         super();
         m_content = param1;
         m_mcCostVec = new Vector.<F_absGrid>();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_mcCostVec.push(new F_absGrid(_loc3_,m_content["fla_mcCost" + (_loc3_ + 1)]));
            _loc3_++;
         }
         m_mcMake = m_content["fla_mcMake"] as MovieClip;
         m_mcItemVec = new Vector.<F_absGrid>();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = new F_absGrid(_loc3_,m_content["fla_mcItem" + (_loc3_ + 1)] as MovieClip);
            _loc2_.buttonMode = true;
            m_mcItemVec.push(_loc2_);
            _loc4_ = GameData.g_propList.getProp(ChildrensDayData.zongziArr[_loc3_]);
            if(_loc4_)
            {
               _loc2_.addOrUpdateIcon(_loc4_);
            }
            _loc2_.addEventListener("click",onClickTarget);
            _loc3_++;
         }
         m_btnGPMake = new F_button(m_content["fla_btnGPMake"] as SimpleButton);
         m_btnMake = new F_button(m_content["fla_btnMake"] as SimpleButton);
         m_mcPlaceVec = new Vector.<OnePlaceToGo>();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_mcPlaceVec.push(new OnePlaceToGo(_loc3_,m_content["fla_mcPlace" + (_loc3_ + 1)] as MovieClip));
            _loc3_++;
         }
         m_mcMaterialVec = new Vector.<OneMeterialItem>();
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            m_mcMaterialVec.push(new OneMeterialItem(_loc3_,m_content["fla_mcMaterial" + (_loc3_ + 1)] as MovieClip));
            _loc3_++;
         }
         DisplayTool.stopMovieClip(m_mcMake);
         m_btnMake.addEventListener("click",onMake);
         m_btnGPMake.addEventListener("click",onGPMake);
      }
      
      private function onMake(param1:MouseEvent) : void
      {
         var _loc2_:int = int(ChildrensDayData.zongziArr[this.m_cost]);
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("先选择要制作哪种粽子吧");
            return;
         }
         if(!ChildrensDayModule.getInstance().checkMaterialEnough(this.m_cost,1))
         {
            PromptControl.getInstance().autoDestroyText("制作粽子所需的材料不足");
            return;
         }
         ChildrensDayModule.getInstance().requestMake(_loc2_,1);
      }
      
      private function onGPMake(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(GameData.me.IAmGP)
         {
            _loc2_ = int(ChildrensDayData.zongziArr[this.m_cost]);
            if(_loc2_ == 0)
            {
               PromptControl.getInstance().autoDestroyText("先选择要制作哪种粽子吧");
               return;
            }
            if(!ChildrensDayModule.getInstance().checkMaterialEnough(this.m_cost,1))
            {
               PromptControl.getInstance().autoDestroyText("制作粽子所需的材料不足");
               return;
            }
            ChildrensDayModule.getInstance().openGPMakePanel(this.m_cost);
         }
         else
         {
            GPControl.getInstance().openQuickPayPanel();
         }
      }
      
      private function onClickTarget(param1:MouseEvent) : void
      {
         cost = (param1.target as F_absGrid).gridID;
      }
      
      public function set cost(param1:int) : void
      {
         if(m_cost == param1)
         {
            return;
         }
         m_cost = param1;
         this.refresh();
      }
      
      public function reset() : void
      {
         var _loc1_:int = 0;
         m_mcMake.gotoAndStop(1);
         this.m_btnGPMake.enabled = true;
         this.m_btnMake.enabled = true;
         DisplayTool.stopMovieClip(m_mcMake);
         _loc1_ = 0;
         while(_loc1_ < this.m_mcCostVec.length)
         {
            this.m_mcCostVec[_loc1_].addOrUpdateIcon(null);
            _loc1_++;
         }
      }
      
      public function startMakeMovie() : void
      {
         this.m_makeSuccess = -1;
         this.m_mcMake.gotoAndPlay(1);
         this.m_mcMake.addFrameScript(this.m_mcMake.totalFrames - 1,onMakeComplete);
         this.m_btnGPMake.enabled = false;
         this.m_btnMake.enabled = false;
      }
      
      private function onMakeComplete() : void
      {
         this.m_mcMake.addFrameScript(this.m_mcMake.totalFrames - 1,null);
         this.m_btnGPMake.enabled = true;
         this.m_btnMake.enabled = true;
         if(m_makeSuccess == 1)
         {
            this.m_mcMake.gotoAndStop(this.m_mcMake.totalFrames);
            PromptControl.getInstance().autoDestroyText("制作成功");
         }
         else
         {
            this.m_mcMake.gotoAndStop(1);
            if(m_makeSuccess == -1)
            {
               PromptControl.getInstance().autoDestroyText("制作超时");
            }
            else if(m_makeSuccess == 0)
            {
               PromptControl.getInstance().autoDestroyText("材料不足");
            }
            else if(m_makeSuccess == 2)
            {
               HintTextControl.getInstance().showBagFullMsg();
            }
            else if(m_makeSuccess == 3)
            {
               PromptControl.getInstance().autoDestroyText("你不是GP，无法使用GP批量制作");
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("制作失败");
            }
         }
      }
      
      public function refresh() : void
      {
         var _loc2_:* = 0;
         var _loc4_:PropBaseData = null;
         _loc2_ = 0;
         while(_loc2_ < this.m_mcMaterialVec.length)
         {
            this.m_mcMaterialVec[_loc2_].refresh();
            _loc2_++;
         }
         var _loc3_:Array = ChildrensDayData.costArr[this.m_cost];
         var _loc1_:int = 0;
         if(_loc3_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_] > 0)
               {
                  _loc4_ = GameData.g_propList.getProp(_loc2_ + 30025);
                  _loc4_.curHeapNum = _loc3_[_loc2_];
                  this.m_mcCostVec[_loc1_].addOrUpdateIcon(_loc4_);
                  if(ChildrensDayData.materialArr[_loc2_] < _loc3_[_loc2_])
                  {
                     this.m_mcCostVec[_loc1_].getSelf().filters = ColorTool.FILTER_GREY_COLOR;
                  }
                  else
                  {
                     this.m_mcCostVec[_loc1_].getSelf().filters = null;
                  }
                  _loc1_++;
               }
               _loc2_++;
            }
         }
         _loc2_ = _loc1_;
         while(_loc2_ < this.m_mcCostVec.length)
         {
            this.m_mcCostVec[_loc2_].addOrUpdateIcon(null);
            this.m_mcCostVec[_loc2_].getSelf().filters = null;
            _loc2_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
         if(!param1)
         {
            this.reset();
         }
      }
      
      public function receiveMakeZongziComplete(param1:int) : void
      {
         m_makeSuccess = param1;
         if(m_makeSuccess != 1)
         {
            this.onMakeComplete();
         }
      }
   }
}

