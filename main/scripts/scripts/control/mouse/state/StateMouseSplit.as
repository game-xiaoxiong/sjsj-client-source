package control.mouse.state
{
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.IconPackage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.ui.Mouse;
   import net.protocol.goods.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.backpack.BackpackControl;
   import ui.backpack.PanelBackpack;
   import ui.base.UITools;
   
   public final class StateMouseSplit extends AbsStateMouse
   {
      
      private var m_sign:DisplayObject;
      
      public function StateMouseSplit(param1:DisplayObjectContainer)
      {
         super(param1);
      }
      
      private function init() : void
      {
         this.m_sign = UITools.getBitmap("SJ_BackPack_SplitIcon");
         this.m_sign.x = -5;
         this.m_sign.y = -5;
      }
      
      override public function enter() : void
      {
         if(!m_sign)
         {
            init();
         }
         Mouse.hide();
         m_mouseContainer.addChild(this.m_sign);
      }
      
      override public function onMouseDown(param1:IMInteractive) : void
      {
         var _iconPackage:IconPackage;
         var _prop:PropBaseData;
         var _propFit:PropFitData;
         var _desc:Array;
         var _data:Array;
         var _pd:PropBaseData;
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var confirmClickOK:*;
         var _arg1:IMInteractive = param1;
         MouseControl.getInstance().switchState(MouseControl.getInstance().m_stateNormal);
         if(!_arg1)
         {
            return;
         }
         if(_arg1 is IMIMoveable)
         {
            if((_arg1 as IMIMoveable).parentMoveAccept is PanelBackpack)
            {
               if(_arg1 is IconPackage)
               {
                  _iconPackage = _arg1 as IconPackage;
                  _prop = _iconPackage.absIconData as PropBaseData;
                  if(_prop.curHeapNum <= 1)
                  {
                     _propFit = GameData.g_propList.getProp(_prop.id) as PropFitData;
                     _desc = _propFit.descString;
                     if(!(_prop.ItemKind2 == 16 && (_desc && _desc.length > 0 && _desc[0] != "")))
                     {
                        HintTextControl.getInstance().showMsgById(704);
                        return;
                     }
                     confirmClickOK = function():void
                     {
                        Send.splitProp(1,_prop.index,int(_data[1]));
                     };
                     _data = (_desc[0] as String).split(",");
                     _pd = GameData.g_propList.getProp(int(_data[0]));
                     _msg = "确定把" + _prop.name + "分解为" + _data[1] + "个" + _pd.name + "吗?";
                     _prompt = new PromptMsgCanCallBack(_msg,"提示",2,confirmClickOK);
                     _prompt.tipContent = "注意：分解前需要把该武魂的星魂石和穿戴的个性道具脱下";
                     _prompt.yesLabel = "确定";
                     _prompt.noLabel = "取消";
                     PromptWindowControl.getInstance().prompt(_prompt);
                  }
                  if(DataBackpackControl.getInstance().validateCanSplitBefore(_prop.index))
                  {
                     BackpackControl.getInstance().openWindowSplit(_prop.index,0);
                     return;
                  }
               }
            }
         }
      }
      
      override public function onMouseUp(param1:IMInteractive) : void
      {
      }
      
      override public function onMouseClick(param1:IMInteractive) : void
      {
         MouseControl.getInstance().switchState(MouseControl.getInstance().m_stateNormal);
      }
      
      override public function exit() : void
      {
         super.exit();
         Mouse.show();
      }
      
      override public function isDragingSomeThing() : Boolean
      {
         return false;
      }
   }
}

