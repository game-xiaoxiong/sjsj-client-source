package func.catchAGhost.ui
{
   import flash.display.MovieClip;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.commonComponent.CommonWindow;
   
   public class RuleDialogPanel extends CommonWindow
   {
      
      private var m_shapeVec:Vector.<RuleShapeUI>;
      
      public function RuleDialogPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_shapeVec = new Vector.<RuleShapeUI>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_shapeVec.push(new RuleShapeUI(m_mainView["fla_mcShape" + _loc1_],this,_loc1_));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "CatchGhost";
         mainViewClass = "CatchGhost_RuleDialog_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc4_:Array = null;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         super.updateWhenShow();
         var _loc2_:CatchAGhostData = CatchAGhostControl.getInstance().funcData;
         switch(_loc2_.curArea - 1)
         {
            case 0:
               _loc4_ = [30209,30210];
               _loc1_ = [1,2];
               break;
            case 1:
               _loc4_ = [30210,30211];
               _loc1_ = [3,4];
               break;
            case 2:
               _loc4_ = [30212,30211];
               _loc1_ = [5,6];
               break;
            case 3:
               _loc4_ = [30211,30212];
               _loc1_ = [7,8];
         }
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            m_shapeVec[_loc3_].updateByAvatarId(_loc4_[_loc3_],_loc1_[_loc3_]);
            _loc3_++;
         }
      }
   }
}

