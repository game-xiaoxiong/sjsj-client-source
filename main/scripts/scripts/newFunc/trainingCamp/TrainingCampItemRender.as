package newFunc.trainingCamp
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.ActivitySend;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.LinkUtils;
   import utils.StringUtil;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class TrainingCampItemRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_textDec:F_label;
      
      private var m_textPoint:F_label;
      
      private var m_textPrice:F_label;
      
      private var m_mcGot:MovieClip;
      
      private var m_mcType:MovieClip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_gridRewardArr:Vector.<F_absGrid>;
      
      private var m_obj:Object;
      
      private var m_tip:F_itemTip;
      
      public function TrainingCampItemRender()
      {
         super();
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_ItemTrainRender") as MovieClip;
         m_textDec = new F_label(m_achRender["fla_textName"]);
         m_textPoint = new F_label(m_achRender["fla_textPoint"]);
         m_mcGot = m_achRender["fla_mcGot"] as MovieClip;
         m_btnGet = m_achRender["fla_btnGot"];
         m_btnGo = m_achRender["fla_btnGo"];
         m_tip = new F_itemTip(m_btnGo);
         m_gridRewardArr = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_gridRewardArr.push(new F_absGrid(_loc1_,m_achRender["fla_mcIcon" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_mcGot.visible = false;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      private function initListener() : void
      {
         m_btnGet.addEventListener("click",onClick);
         m_btnGo.addEventListener("click",onGo);
      }
      
      private function removeListener() : void
      {
         m_btnGet.removeEventListener("click",onClick);
         m_btnGo.removeEventListener("click",onGo);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         TrainingCampControl.getInstance().closePanel();
         LinkUtils.gotoTask(int(m_obj["goType"]),int(m_obj["GoParam"]));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         ActivitySend.requestTrainingCampTaskReward(m_obj["Id"]);
      }
      
      override public function newInstance() : *
      {
         return new TrainingCampItemRender();
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         m_obj = param1;
         m_textDec.text = param1["Desc"];
         var _loc5_:Array = TrainingCampControl.getInstance().getTaskArr(m_obj["Id"]);
         if(_loc5_[0] < int(param1["Progress"]))
         {
            m_textPoint.htmlText = "(<font color=\'#FF0000\'>" + _loc5_[0] + "</font>/" + param1["Progress"] + ")";
         }
         else
         {
            m_textPoint.htmlText = "(" + _loc5_[0] + "/" + param1["Progress"] + ")";
         }
         m_tip.tipContent = param1["tips"];
         m_tip.tipWidth = 300;
         var _loc4_:Array = StringUtil.extractStringToNumberInArray(param1["RewardList"]);
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc3_ = _loc4_[_loc2_];
            if(_loc3_)
            {
               m_gridRewardArr[_loc2_].visible = true;
               m_gridRewardArr[_loc2_].addOrUpdateIconByNormalId(_loc4_[_loc2_]);
            }
            else
            {
               m_gridRewardArr[_loc2_].visible = false;
            }
            _loc2_++;
         }
         m_mcGot.visible = false;
         m_btnGet.visible = false;
         m_btnGo.visible = false;
         if(_loc5_[1])
         {
            m_mcGot.visible = true;
         }
         else if(_loc5_[0] >= int(param1["Progress"]))
         {
            m_btnGet.visible = true;
         }
         else
         {
            m_btnGo.visible = true;
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 3;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(m_achRender.hasEventListener("mouseOver"))
         {
            removeListener();
         }
      }
   }
}

